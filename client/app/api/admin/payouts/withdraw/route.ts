import { NextRequest, NextResponse } from "next/server";
import { getOrderDbPool } from "@/lib/db";
import {
  recordWithdrawalRequest,
  recordWithdrawalExecution,
  getEscrowMetricsForMerchant,
  getMerchantFullHistory,
} from "@/lib/api/payout-escrow-store";

export async function GET(req: NextRequest) {
  try {
    const searchParams = req.nextUrl?.searchParams || new URL(req.url, "http://localhost:3000").searchParams;
    const rawSellerId = searchParams.get("sellerId") || searchParams.get("userId") || searchParams.get("id");
    const sellerId =
      rawSellerId &&
      rawSellerId !== "undefined" &&
      rawSellerId !== "null" &&
      rawSellerId !== "ALL" &&
      rawSellerId.trim() !== ""
        ? rawSellerId.trim()
        : null;

    if (!sellerId) {
      // If no sellerId, return all history for Admin overview with clean default numbers
      const allHistory = await getMerchantFullHistory(null);
      return NextResponse.json({
        success: true,
        data: {
          sellerId: null,
          grossSales: 0,
          commissionRate: 0.035,
          platformCommission: 0,
          netSales: 0,
          totalOrdersCount: 0,
          deliveredCount: 0,
          deliveredGross: 0,
          deliveredNet: 0,
          escrowLocked: 0,
          adminGrantedBalance: 0,
          totalWithdrawn: 0,
          withdrawableBalance: 0,
          pendingRequestAmount: 0,
          hasPendingRequest: false,
          history: allHistory,
        },
      });
    }

    // 1. Fetch order metrics for this merchant safely
    let grossSales = 0;
    let totalOrdersCount = 0;
    let deliveredCount = 0;
    let deliveredGross = 0;

    try {
      const orderPool = getOrderDbPool();
      const oClient = await orderPool.connect();
      try {
        const oRes = await oClient.query(
          `
          SELECT 
            COUNT(DISTINCT o.id)::int AS count,
            COALESCE(SUM(CASE WHEN o."subtotalAmount" > 0 THEN o."subtotalAmount" ELSE o."totalAmount" END), 0)::numeric AS gross,
            COUNT(DISTINCT CASE WHEN o.status = 'DELIVERED' THEN o.id END)::int AS delivered_count,
            COALESCE(SUM(CASE WHEN o.status = 'DELIVERED' THEN (CASE WHEN o."subtotalAmount" > 0 THEN o."subtotalAmount" ELSE o."totalAmount" END) ELSE 0 END), 0)::numeric AS delivered_gross
          FROM orders o
          WHERE (o."sellerId"::text = $1 OR o."deliveryAddress"::text LIKE $2)
            AND (o."paymentStatus" = 'PAID' OR o.status = 'DELIVERED')
          `,
          [String(sellerId), `%"sellerId":"${sellerId}"%`]
        );
        if (oRes.rows.length > 0) {
          const r = oRes.rows[0];
          totalOrdersCount = Number(r.count || 0);
          grossSales = Number(r.gross || 0);
          deliveredCount = Number(r.delivered_count || 0);
          deliveredGross = Number(r.delivered_gross || 0);
        }
      } finally {
        oClient.release();
      }
    } catch (ordErr: any) {
      console.warn("[Withdraw API] Order metrics warning (safe fallback):", ordErr.message);
    }

    const COMMISSION_RATE = 0.035;
    grossSales = Math.round(grossSales * 100) / 100;
    const platformCommission = Math.round(grossSales * COMMISSION_RATE * 100) / 100;
    const netSales = Math.max(0, Math.round((grossSales - platformCommission) * 100) / 100);
    const deliveredNet = Math.max(0, Math.round(deliveredGross * (1 - COMMISSION_RATE) * 100) / 100);

    // 2. Fetch grants, payouts, and history from Escrow Store
    const escrowMetrics = await getEscrowMetricsForMerchant(sellerId);
    const adminGrantedBalance = escrowMetrics.adminGrantedBalance;
    const totalWithdrawn = escrowMetrics.totalWithdrawn;
    const withdrawableBalance = escrowMetrics.withdrawableBalance;
    const escrowLocked = Math.max(0, Math.round((netSales - adminGrantedBalance) * 100) / 100);
    const history = await getMerchantFullHistory(sellerId);

    return NextResponse.json({
      success: true,
      data: {
        sellerId,
        grossSales,
        commissionRate: COMMISSION_RATE,
        platformCommission,
        netSales,
        totalOrdersCount,
        deliveredCount,
        deliveredGross,
        deliveredNet,
        escrowLocked,
        adminGrantedBalance,
        totalWithdrawn,
        withdrawableBalance,
        pendingRequestAmount: escrowMetrics.pendingRequestAmount,
        hasPendingRequest: escrowMetrics.hasPendingRequest,
        history,
      },
    });
  } catch (err: any) {
    console.error("[Withdraw API GET Error]", err);
    return NextResponse.json(
      { success: false, error: err.message || "Failed to load withdrawal details" },
      { status: 500 }
    );
  }
}

export async function POST(req: NextRequest) {
  try {
    const body = await req.json().catch(() => ({}));
    const {
      action = "request", // "request" | "withdraw" | "payout"
      sellerId,
      amount,
      destination = "Telebirr",
      accountNumber = "",
      accountHolderName = "Merchant",
      notes = "",
      role = "SELLER",
      shopName = "Merchant Enterprise",
      sellerName = "Merchant",
      email = "",
    } = body || {};

    const cleanSellerId =
      sellerId &&
      String(sellerId).trim() !== "" &&
      String(sellerId) !== "undefined" &&
      String(sellerId) !== "null"
        ? String(sellerId).trim()
        : null;

    if (!cleanSellerId) {
      return NextResponse.json(
        { success: false, error: "Seller ID is required for withdrawal actions." },
        { status: 400 }
      );
    }

    const withdrawAmount = Number(amount);
    if (!withdrawAmount || isNaN(withdrawAmount) || withdrawAmount <= 0) {
      return NextResponse.json(
        { success: false, error: "Please enter a valid amount greater than zero." },
        { status: 400 }
      );
    }

    const normalizedAction = String(action).toLowerCase().trim();

    // 1. Get current granted & withdrawable metrics
    const escrowMetrics = await getEscrowMetricsForMerchant(cleanSellerId);

    // ACTION 1: Merchant submits a Withdrawal Request to Admin
    if (normalizedAction === "request") {
      const { requestId, txRef } = await recordWithdrawalRequest({
        sellerId: cleanSellerId,
        amount: withdrawAmount,
        destination,
        accountNumber,
        accountHolderName,
        notes,
        role,
        shopName,
        sellerName,
        email,
      });

      return NextResponse.json({
        success: true,
        message: `የገንዘብ ማውጣት ጥያቄ (ETB ${withdrawAmount.toLocaleString()}) ለአድሚን ደርሷል። አድሚኑ ኦርደሮቹ ለደንበኛ መድረሳቸውን አረጋግጦ ፍቃድ ይሰጣል። (Withdrawal request submitted to Admin. Admin will verify customer delivery before granting clearance.)`,
        requestId,
        txRef,
        status: "REQUESTED",
        amount: withdrawAmount,
      });
    }

    // ACTION 2: Merchant executes Withdrawal (STRICTLY GATED BY ADMIN GRANT!)
    if (normalizedAction === "withdraw" || normalizedAction === "payout") {
      // 1. Strict check: Has Admin granted any clearance?
      if (escrowMetrics.adminGrantedBalance <= 0) {
        return NextResponse.json(
          {
            success: false,
            code: "NO_ADMIN_GRANT",
            error:
              "ገንዘብ ማውጣት አይቻልም፡ አድሚን ኦርደሩ ለደንበኛ መድረሱን አረጋግጦ ፍቃድ (Grant) እስካልሰጠ ድረስ ምንም ዓይነት ገንዘብ ማውጣት አይፈቀድም። እባክዎ አስቀድመው የማውጣት ጥያቄ ለአድሚን ያቅርቡ። (Cannot withdraw: Admin has not granted any withdrawal clearance yet. Delivery must be verified by Admin first.)",
            availableBalance: 0,
            adminGrantedBalance: 0,
            escrowLocked: escrowMetrics.escrowLocked ?? 0,
          },
          { status: 400 }
        );
      }

      // 2. Strict check: Does requested amount exceed granted remaining balance?
      if (withdrawAmount > escrowMetrics.withdrawableBalance) {
        return NextResponse.json(
          {
            success: false,
            code: "EXCEEDS_GRANTED_BALANCE",
            error: `የጠየቁት የገንዘብ መጠን (ETB ${withdrawAmount.toLocaleString()}) በአድሚን ከተፈቀደሎት ቀሪ ሂሳብ (ETB ${escrowMetrics.withdrawableBalance.toLocaleString()}) በላይ ነው። ከተፈቀደሎት መጠን በላይ ማውጣት ፈጽሞ አይፈቀድም! (Cannot withdraw ETB ${withdrawAmount.toLocaleString()}: Exceeds Admin-granted available balance of ETB ${escrowMetrics.withdrawableBalance.toLocaleString()}.)`,
            availableBalance: escrowMetrics.withdrawableBalance,
            adminGrantedBalance: escrowMetrics.adminGrantedBalance,
            totalWithdrawn: escrowMetrics.totalWithdrawn,
          },
          { status: 400 }
        );
      }

      // 3. Execute withdrawal and record in merchant_withdrawals
      const { withdrawalId, txRef, remainingBalance } = await recordWithdrawalExecution({
        sellerId: cleanSellerId,
        amount: withdrawAmount,
        destination,
        accountNumber,
        accountHolderName,
        notes,
        role,
        shopName,
        sellerName,
        email,
      });

      return NextResponse.json({
        success: true,
        message: `ክፍያዎ ETB ${withdrawAmount.toLocaleString()} በተሳካ ሁኔታ ተፈጽሟል። (Withdrawal of ETB ${withdrawAmount.toLocaleString()} successfully processed to ${destination}.)`,
        payoutId: withdrawalId,
        txRef,
        status: "COMPLETED",
        amount: withdrawAmount,
        destination,
        accountNumber,
        remainingWithdrawableBalance: remainingBalance,
        adminGrantedBalance: escrowMetrics.adminGrantedBalance,
        totalWithdrawn: escrowMetrics.totalWithdrawn + withdrawAmount,
      });
    }

    return NextResponse.json(
      { success: false, error: `Invalid action: ${action}. Expected 'request' or 'withdraw'.` },
      { status: 400 }
    );
  } catch (err: any) {
    console.error("[Withdraw API Exception]", err);
    return NextResponse.json(
      { success: false, error: err.message || "Failed to process withdrawal action" },
      { status: 500 }
    );
  }
}
