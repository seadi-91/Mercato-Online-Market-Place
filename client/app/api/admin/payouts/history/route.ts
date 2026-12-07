import { NextRequest, NextResponse } from "next/server";
import { getMerchantFullHistory } from "@/lib/api/payout-escrow-store";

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

    const history = await getMerchantFullHistory(sellerId);

    const totalWithdrawnAmount = (history.withdrawals || []).reduce((sum, w) => sum + (Number(w.amount) || 0), 0);
    const totalGrantedAmount = (history.grants || []).reduce((sum, g) => sum + (Number(g.amount) || 0), 0);
    const pendingRequests = (history.requests || []).filter((r) => r.status === "REQUESTED");
    const totalPendingRequestsAmount = pendingRequests.reduce((sum, r) => sum + (Number(r.amount) || 0), 0);

    return NextResponse.json({
      success: true,
      data: {
        sellerId: sellerId || "ALL",
        withdrawals: history.withdrawals || [],
        grants: history.grants || [],
        requests: history.requests || [],
        summary: {
          totalWithdrawnAmount,
          totalGrantedAmount,
          pendingRequestsCount: pendingRequests.length,
          totalPendingRequestsAmount,
          totalWithdrawalsCount: (history.withdrawals || []).length,
          totalGrantsCount: (history.grants || []).length,
        },
      },
    });
  } catch (err: any) {
    console.error("[Payout History API Error]", err);
    return NextResponse.json(
      { success: false, error: err.message || "Failed to load payout history" },
      { status: 500 }
    );
  }
}
