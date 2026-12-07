import { NextRequest, NextResponse } from "next/server";
import { recordAdminGrant } from "@/lib/api/payout-escrow-store";

export async function POST(req: NextRequest) {
  try {
    const body = await req.json().catch(() => ({}));
    const {
      sellerId,
      amount,
      notes = "Admin verified customer delivery and authorized withdrawal clearance",
      verificationConfirmed = true,
      requestId,
      role = "SELLER",
      sellerName = "Merchant",
      shopName = "Merchant Enterprise",
      email = "",
      phoneNumber = "",
      bankName = "Commercial Bank of Ethiopia (CBE)",
      bankAccountNumber = "1000000000000",
      bankAccountHolderName = "Merchant Account",
    } = body || {};

    const cleanSellerId =
      sellerId && String(sellerId).trim() !== "" && String(sellerId) !== "undefined" && String(sellerId) !== "null"
        ? String(sellerId).trim()
        : null;

    if (!cleanSellerId) {
      return NextResponse.json(
        { success: false, error: "Seller ID or Supplier ID is required." },
        { status: 400 }
      );
    }

    const grantAmount = Number(amount);
    if (!grantAmount || grantAmount <= 0) {
      return NextResponse.json(
        { success: false, error: "Please enter a valid grant amount greater than zero." },
        { status: 400 }
      );
    }

    if (!verificationConfirmed) {
      return NextResponse.json(
        {
          success: false,
          error: "Admin must verify that customer has received the delivered order before granting withdrawal clearance.",
        },
        { status: 400 }
      );
    }

    const { grantId, txRef } = await recordAdminGrant({
      sellerId: String(sellerId),
      amount: grantAmount,
      notes,
      requestId,
      role,
      sellerName,
      shopName,
      email,
      phoneNumber,
      bankName,
      bankAccountNumber,
      bankAccountHolderName,
    });

    return NextResponse.json({
      success: true,
      message: `Successfully granted ETB ${grantAmount.toLocaleString()} withdrawal eligibility for ${shopName}.`,
      grantId,
      txRef,
      grantedAmount: grantAmount,
    });
  } catch (err: any) {
    console.error("[Grant API Exception]", err);
    return NextResponse.json(
      { success: false, error: err.message || "Failed to grant withdrawal clearance." },
      { status: 500 }
    );
  }
}

export async function GET(req: NextRequest) {
  try {
    const searchParams = req.nextUrl?.searchParams || new URL(req.url, "http://localhost:3000").searchParams;
    const rawSellerId = searchParams.get("sellerId") || searchParams.get("userId");
    const sellerId =
      rawSellerId && rawSellerId !== "undefined" && rawSellerId !== "null" && rawSellerId.trim() !== ""
        ? rawSellerId.trim()
        : null;

    const { getEscrowMetricsForMerchant } = await import("@/lib/api/payout-escrow-store");
    if (sellerId) {
      const metrics = await getEscrowMetricsForMerchant(sellerId);
      return NextResponse.json({ success: true, data: metrics });
    }

    return NextResponse.json({ success: true, message: "Grant API alive" });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || "Failed to fetch grants." },
      { status: 500 }
    );
  }
}
