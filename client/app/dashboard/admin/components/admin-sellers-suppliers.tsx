"use client";

import React, { useEffect, useMemo, useState } from "react";
import { useSearchParams } from "next/navigation";
import {
  Building2,
  Users,
  Search,
  CheckCircle2,
  AlertTriangle,
  ShieldCheck,
  Phone,
  Mail,
  RefreshCw,
  X,
  MoreVertical,
  ArrowRight,
  ArrowLeft,
  Send,
  Wallet,
  TrendingUp,
  Percent,
  Copy,
  Store,
  FileText,
  Landmark,
  Package,
  Info,
  Trash2,
  Clock,
  Lock,
  ArrowUpRight,
} from "lucide-react";
import { toast } from "sonner";
import { useTranslation } from "@/store/language-store";
import { useThemeStore } from "@/store/theme-store";
import { LanguageSelector } from "@/components/common/language-selector";
import { PAYOUT_TRANSLATIONS, type PayoutsTranslationDictionary } from "@/lib/i18n/payout-translations";
import type { SellerSupplierItem } from "@/app/api/admin/sellers-suppliers/route";

interface PayoutSuccessModalData {
  txRef: string;
  amount: number;
  merchant: string;
  sellerName?: string;
  bankName?: string;
  bankAccountNumber?: string;
  previousBalance?: number;
  remainingBalance?: number;
  email?: string;
}

export function AdminSellersSuppliers() {
  const { t, language } = useTranslation();
  const searchParams = useSearchParams();
  const { theme } = useThemeStore();
  const isLight = theme === "light";
  const isSystem = theme === "system";

  // Multi-language translation helper with fallback
  const tr = (key: keyof PayoutsTranslationDictionary, fallback?: string): string => {
    const dict = PAYOUT_TRANSLATIONS[language] || PAYOUT_TRANSLATIONS.en;
    return dict[key] || PAYOUT_TRANSLATIONS.en[key] || fallback || key;
  };

  // Theme styling tokens
  const cardBg = isLight
    ? "bg-white border-slate-200 shadow-sm"
    : isSystem
    ? "bg-[#0c1630] border-blue-500/25 shadow-xl shadow-blue-950/30"
    : "bg-[#0d121f]/90 border-white/10 shadow-xl shadow-black/40";

  const textHeading = isLight ? "text-slate-900" : isSystem ? "text-blue-50" : "text-white";
  const textSub = isLight ? "text-slate-700" : isSystem ? "text-blue-100/90" : "text-zinc-300";
  const textMuted = isLight ? "text-slate-500" : isSystem ? "text-blue-300/70" : "text-zinc-400";
  const borderDivider = isLight ? "border-slate-200" : isSystem ? "border-blue-500/20" : "border-white/10";
  const hoverRowBg = isLight ? "hover:bg-slate-50" : isSystem ? "hover:bg-blue-900/25" : "hover:bg-white/[0.03]";

  const inputBg = isLight
    ? "bg-white border-slate-200 text-slate-900 placeholder-slate-400 focus:border-indigo-500"
    : isSystem
    ? "bg-[#070e20] border-blue-500/30 text-blue-100 placeholder-blue-300/40 focus:border-indigo-400"
    : "bg-black/40 border-white/10 text-white placeholder-zinc-500 focus:border-indigo-500";

  // Data states
  const [merchants, setMerchants] = useState<SellerSupplierItem[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchQuery, setSearchQuery] = useState("");
  const [roleFilter, setRoleFilter] = useState<"ALL" | "SELLER" | "SUPPLIER" | "PAYOUT_READY">("ALL");

  // Summary counters
  const [summary, setSummary] = useState({
    totalMerchants: 0,
    sellersCount: 0,
    suppliersCount: 0,
    totalGrossSales: 0,
    totalCommission: 0,
    totalAvailablePayout: 0,
  });

  // Action Menu state (3-dots dropdown)
  const [activeMenuId, setActiveMenuId] = useState<string | null>(null);

  // Selected merchant for Payout Modal
  const [payoutMerchant, setPayoutMerchant] = useState<SellerSupplierItem | null>(null);
  const [transferAmount, setTransferAmount] = useState<number>(0);
  const [transferNotes, setTransferNotes] = useState<string>("");
  const [isTransferring, setIsTransferring] = useState(false);

  // Merchant details modal
  const [detailMerchant, setDetailMerchant] = useState<SellerSupplierItem | null>(null);

  // Delete merchant modal state
  const [deleteMerchant, setDeleteMerchant] = useState<SellerSupplierItem | null>(null);
  const [isDeletingMerchant, setIsDeletingMerchant] = useState(false);

  // Verification states for Chapa return
  const [verifyingPayout, setVerifyingPayout] = useState(false);
  const [successModalData, setSuccessModalData] = useState<PayoutSuccessModalData | null>(null);
  const [isDeliveryConfirmed, setIsDeliveryConfirmed] = useState(true);

  // History Modal states
  const [historyMerchant, setHistoryMerchant] = useState<SellerSupplierItem | null>(null);
  const [merchantHistory, setMerchantHistory] = useState<{
    withdrawals: any[];
    grants: any[];
    requests: any[];
  } | null>(null);
  const [isLoadingHistory, setIsLoadingHistory] = useState(false);
  const [historyTab, setHistoryTab] = useState<"withdrawals" | "grants" | "requests">("withdrawals");

  const handleOpenHistory = async (merchant: SellerSupplierItem) => {
    setHistoryMerchant(merchant);
    setIsLoadingHistory(true);
    setActiveMenuId(null);
    try {
      const res = await fetch(
        `/api/admin/payouts/history?sellerId=${encodeURIComponent(merchant.userId || merchant.id)}`
      );
      const json = await res.json();
      if (json.success && json.data) {
        setMerchantHistory({
          withdrawals: json.data.withdrawals || [],
          grants: json.data.grants || [],
          requests: json.data.requests || [],
        });
      }
    } catch {
      toast.error("Failed to load merchant history");
    } finally {
      setIsLoadingHistory(false);
    }
  };

  const [payoutNotice, setPayoutNotice] = useState<{
    show: boolean;
    txRef?: string;
    amount?: string;
    merchant?: string;
    rem?: string;
  } | null>(null);

  const [cancelNotice, setCancelNotice] = useState<{
    show: boolean;
    txRef?: string;
    merchant?: string;
    message?: string;
  } | null>(null);

  // Fetch sellers and suppliers
  const fetchMerchants = async () => {
    setLoading(true);
    try {
      const res = await fetch("/api/admin/sellers-suppliers");
      const json = await res.json();
      if (json.success && Array.isArray(json.data)) {
        setMerchants(json.data);
        if (json.summary) {
          setSummary(json.summary);
        }

        // If backend auto-reconciliation caught a recently verified payout:
        if (json.recentlyVerifiedPayout) {
          const p = json.recentlyVerifiedPayout;
          setSuccessModalData({
            txRef: p.txRef,
            amount: Number(p.amount || 0),
            merchant: p.merchant || "Merchant",
            sellerName: p.sellerName,
            bankName: p.bankName,
            bankAccountNumber: p.bankAccountNumber,
            previousBalance: p.previousBalance ? Number(p.previousBalance) : undefined,
            remainingBalance: p.remainingBalance ? Number(p.remainingBalance) : undefined,
            email: p.email,
          });
          setPayoutNotice({
            show: true,
            txRef: p.txRef,
            amount: String(p.amount),
            merchant: p.merchant,
            rem: String(p.remainingBalance),
          });
          toast.success(
            `Payment Verified: ETB ${Number(p.amount || 0).toLocaleString()} transferred. Remaining balance updated.`
          );
        }
      } else {
        toast.error(json.error || "Failed to load merchants");
      }
    } catch (err: any) {
      toast.error(err.message || "Failed to load sellers and suppliers");
    } finally {
      setLoading(false);
    }
  };

  // Check URL params & sessionStorage for Chapa return and verify transaction status
  useEffect(() => {
    let rawTxRef =
      searchParams?.get("tx_ref") ||
      searchParams?.get("trx_ref") ||
      searchParams?.get("reference");
    let action = searchParams?.get("payout_action");

    // Also check window.location directly in case Next.js searchParams didn't parse due to double query marks
    if (typeof window !== "undefined") {
      const fullUrl = window.location.href;
      if (!rawTxRef) {
        const match = fullUrl.match(/[?&](?:tx_ref|trx_ref|reference)=([^&?#]+)/i);
        if (match) rawTxRef = decodeURIComponent(match[1]);
      }
      if (!action && (fullUrl.includes("payout_action=verify") || rawTxRef)) {
        action = "verify";
      }

      // Also check sessionStorage for active in-flight transfer
      if (!rawTxRef) {
        const storedTxRef = sessionStorage.getItem("active_payout_tx_ref");
        const storedTime = Number(sessionStorage.getItem("active_payout_time") || 0);
        if (storedTxRef && Date.now() - storedTime < 30 * 60 * 1000) {
          rawTxRef = storedTxRef;
          action = "verify";
        }
      }
    }

    const cleanTxRef = rawTxRef ? rawTxRef.split(/[?&#]/)[0].trim() : null;

    if (cleanTxRef && (action === "verify" || cleanTxRef.startsWith("TX-PAYOUT-"))) {
      setVerifyingPayout(true);
      fetch(`/api/admin/payouts/verify?tx_ref=${encodeURIComponent(cleanTxRef)}`)
        .then((res) => res.json())
        .then((data) => {
          setVerifyingPayout(false);
          if (typeof window !== "undefined") {
            sessionStorage.removeItem("active_payout_tx_ref");
            sessionStorage.removeItem("active_payout_time");
          }
          if (data.verified && data.success) {
            // 1. Open the prominent "Payment Successful" confirmation modal
            setSuccessModalData({
              txRef: data.txRef || cleanTxRef,
              amount: Number(data.amount || 0),
              merchant: data.merchant || "Merchant",
              sellerName: data.sellerName,
              bankName: data.bankName,
              bankAccountNumber: data.bankAccountNumber,
              previousBalance: data.previousBalance ? Number(data.previousBalance) : undefined,
              remainingBalance: data.remainingBalance ? Number(data.remainingBalance) : undefined,
              email: data.email,
            });

            // 2. Set the success top banner
            setPayoutNotice({
              show: true,
              txRef: data.txRef || cleanTxRef,
              amount: data.amount ? String(data.amount) : undefined,
              merchant: data.merchant,
              rem: data.remainingBalance ? String(data.remainingBalance) : undefined,
            });

            toast.success(
              `Payment Successful: ETB ${Number(data.amount || 0).toLocaleString()} transferred. Remaining balance updated.`
            );
          } else if (data.pending) {
            // Transaction still processing on Chapa
            toast.info("Payment authorization is processing on Chapa...");
          } else {
            // Payment was NOT completed on Chapa (cancelled, back button pressed, or test failed)
            // DO NOT DEDUCT ANY MONEY! DO NOT SEND ANY EMAIL!
            setCancelNotice({
              show: true,
              txRef: data.txRef || cleanTxRef,
              merchant: data.merchant,
              message:
                data.message ||
                "Payment was not completed or was cancelled on Chapa. No funds were deducted from merchant balance.",
            });
            toast.warning("Chapa payment cancelled or not completed. No funds were deducted.");
          }
          fetchMerchants();
        })
        .catch(() => {
          setVerifyingPayout(false);
          fetchMerchants();
        });
    }
  }, [searchParams]);

  useEffect(() => {
    fetchMerchants();
  }, []);

  // Filtered merchants
  const filteredMerchants = useMemo(() => {
    return merchants.filter((m) => {
      // Role filter
      if (roleFilter === "SELLER" && m.role !== "SELLER") return false;
      if (roleFilter === "SUPPLIER" && m.role !== "SUPPLIER") return false;
      if (roleFilter === "PAYOUT_READY" && m.availableBalance <= 0) return false;

      // Search query
      if (searchQuery.trim()) {
        const q = searchQuery.toLowerCase();
        const matchesShop = m.shopName.toLowerCase().includes(q);
        const matchesName = m.fullName.toLowerCase().includes(q);
        const matchesPhone = m.phoneNumber.toLowerCase().includes(q);
        const matchesEmail = m.email.toLowerCase().includes(q);
        const matchesTin = (m.tinNumber || "").toLowerCase().includes(q);
        const matchesCity = m.city.toLowerCase().includes(q);
        if (!matchesShop && !matchesName && !matchesPhone && !matchesEmail && !matchesTin && !matchesCity) {
          return false;
        }
      }
      return true;
    });
  }, [merchants, roleFilter, searchQuery]);

  // Open payout modal from 3-dots action dropdown
  const handleOpenPayout = (merchant: SellerSupplierItem) => {
    setPayoutMerchant(merchant);
    setTransferAmount(merchant.availableBalance > 0 ? merchant.availableBalance : 0);
    setTransferNotes(`MercatoX payout disbursement for ${merchant.shopName}`);
    setActiveMenuId(null);
  };

  // Dynamic Remaining Balance calculation
  const remainingBalance = payoutMerchant
    ? Math.max(0, Math.round((payoutMerchant.availableBalance - (transferAmount || 0)) * 100) / 100)
    : 0;

  // Dedicated Handler: Return to Sellers & Suppliers Payout page cleanly
  const handleBackToPayouts = () => {
    setSuccessModalData(null);
    setPayoutMerchant(null);
    setPayoutNotice(null);
    setCancelNotice(null);
    fetchMerchants();
    if (typeof window !== "undefined") {
      sessionStorage.removeItem("active_payout_tx_ref");
      sessionStorage.removeItem("active_payout_time");
      window.history.replaceState({}, "", "/dashboard/admin?tab=sellers-suppliers");
    }
  };

  // Grant Withdrawal Clearance: verifies customer delivery and authorizes merchant to withdraw
  const handleExecuteGrant = async () => {
    if (!payoutMerchant) return;
    if (transferAmount <= 0) {
      toast.error("Please enter a valid grant amount greater than zero.");
      return;
    }

    if (!isDeliveryConfirmed) {
      toast.error("Please confirm that delivery to customer has been verified.");
      return;
    }

    setIsTransferring(true);
    try {
      const res = await fetch("/api/admin/payouts/grant", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          sellerId: payoutMerchant.userId || payoutMerchant.id,
          sellerName: payoutMerchant.fullName,
          shopName: payoutMerchant.shopName,
          phoneNumber: payoutMerchant.phoneNumber,
          email: payoutMerchant.email,
          amount: transferAmount,
          bankName: payoutMerchant.bankName,
          bankAccountNumber: payoutMerchant.bankAccountNumber,
          bankAccountHolderName: payoutMerchant.bankAccountHolderName,
          notes: transferNotes || "Admin verified customer delivery and authorized withdrawal clearance",
          role: payoutMerchant.role,
          verificationConfirmed: true,
        }),
      });

      const data = await res.json();
      if (!data.success) {
        throw new Error(data.error || "Failed to grant withdrawal clearance");
      }

      toast.success(
        tr("grantSuccess") ||
          `Successfully granted ETB ${transferAmount.toLocaleString()} withdrawal eligibility for ${payoutMerchant.shopName}!`
      );
      setPayoutMerchant(null);
      setTransferAmount(0);
      setTransferNotes("");
      fetchMerchants();
    } catch (err: any) {
      toast.error(err.message || "Failed to grant withdrawal clearance");
    } finally {
      setIsTransferring(false);
    }
  };

  const copyToClipboard = (text: string, label: string) => {
    navigator.clipboard.writeText(text);
    toast.success(`${label} copied to clipboard!`);
    setActiveMenuId(null);
  };

  return (
    <div className="space-y-6">
      {/* Verifying Status Indicator */}
      {verifyingPayout && (
        <div className="flex items-center gap-3 p-4 rounded-xl border border-indigo-500/30 bg-indigo-500/10 text-indigo-300 backdrop-blur-xl animate-in fade-in">
          <RefreshCw className="h-5 w-5 animate-spin text-indigo-400 shrink-0" />
          <div>
            <p className="font-semibold text-white">{tr("verifyingWithChapa")}</p>
            <p className="text-xs text-indigo-200">{tr("checkingStatus")}</p>
          </div>
        </div>
      )}

      {/* Verified Success Alert Notice (Only when Chapa confirms success) */}
      {payoutNotice?.show && (
        <div className="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 p-4 rounded-xl border border-emerald-500/40 bg-emerald-500/10 text-emerald-300 backdrop-blur-xl animate-in fade-in slide-in-from-top-4">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-emerald-500/20 text-emerald-400">
              <CheckCircle2 className="h-5 w-5" />
            </div>
            <div>
              <p className="font-semibold text-white">
                ✅ {tr("paymentSuccessfulTitle")}
              </p>
              <p className="text-xs text-emerald-200/90 mt-0.5">
                {tr("transferredPayoutAmount")}: <span className="font-mono font-bold text-white">ETB {payoutNotice.amount}</span> | {tr("beneficiaryMerchant")}{" "}
                <span className="font-medium text-white">{payoutNotice.merchant}</span> | {tr("newRemainingBalance")}{" "}
                <span className="font-mono font-bold text-cyan-300">ETB {payoutNotice.rem || "0"}</span> | Ref:{" "}
                <span className="font-mono text-emerald-400">{payoutNotice.txRef}</span>
              </p>
              <p className="text-[11px] text-emerald-300/80 mt-0.5">
                📧 {tr("emailStatementsDispatched")}
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={() => setPayoutNotice(null)}
            className="self-end sm:self-center px-3 py-1.5 rounded-lg border border-emerald-500/30 bg-emerald-500/20 text-xs font-medium hover:bg-emerald-500/30 text-emerald-200 cursor-pointer"
          >
            {tr("dismiss")}
          </button>
        </div>
      )}

      {/* Cancelled / Abandoned Notice (When payment was not completed on Chapa) */}
      {cancelNotice?.show && (
        <div className="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 p-4 rounded-xl border border-amber-500/40 bg-amber-500/10 text-amber-300 backdrop-blur-xl animate-in fade-in slide-in-from-top-4">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-amber-500/20 text-amber-400">
              <AlertTriangle className="h-5 w-5" />
            </div>
            <div>
              <p className="font-semibold text-white">
                ⚠️ {tr("payoutCancelledTitle")}
              </p>
              <p className="text-xs text-amber-200/90 mt-0.5">
                {tr("payoutCancelledDesc")}
              </p>
              {cancelNotice.txRef && (
                <p className="text-[11px] font-mono text-zinc-400 mt-0.5">
                  Ref: {cancelNotice.txRef} {cancelNotice.merchant ? `· ${cancelNotice.merchant}` : ""}
                </p>
              )}
            </div>
          </div>
          <button
            type="button"
            onClick={() => setCancelNotice(null)}
            className="self-end sm:self-center px-3 py-1.5 rounded-lg border border-amber-500/30 bg-amber-500/20 text-xs font-medium hover:bg-amber-500/30 text-amber-200 cursor-pointer"
          >
            {tr("dismiss")}
          </button>
        </div>
      )}

      {/* Page Header with Multilingual Language Selector & Refresh */}
      <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <h1 className={`text-2xl font-bold tracking-tight ${textHeading} flex items-center gap-2.5`}>
            <Building2 className="h-6 w-6 text-indigo-400" />
            {tr("pageTitle")}
          </h1>
          <p className={`text-xs sm:text-sm ${textMuted} mt-1`}>
            {tr("pageSubtitle")}
          </p>
        </div>

        <div className="flex items-center gap-2.5">
          {/* Dedicated Multilingual Language Switcher */}
          <LanguageSelector variant="compact" showLabel={true} />

          <button
            type="button"
            onClick={fetchMerchants}
            disabled={loading}
            className={`flex items-center gap-2 px-3.5 py-2 rounded-xl border text-xs font-medium transition-all cursor-pointer ${
              isLight
                ? "border-slate-200 bg-white hover:bg-slate-50 text-slate-700 shadow-sm"
                : "border-white/10 bg-white/5 hover:bg-white/10 text-zinc-300"
            }`}
          >
            <RefreshCw className={`h-3.5 w-3.5 ${loading ? "animate-spin text-indigo-400" : ""}`} />
            <span>{tr("refresh")}</span>
          </button>
        </div>
      </div>

      {/* Overview Stat Cards */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-2.5 sm:gap-3">
        {/* Card 1: Total Merchants */}
        <div className={`p-2.5 sm:p-3 rounded-xl border ${cardBg} relative overflow-hidden backdrop-blur-xl transition-all hover:shadow-md`}>
          <div className="flex items-center justify-between">
            <span className={`text-[10.5px] sm:text-[11px] font-medium ${textMuted} truncate`}>
              {tr("totalRegisteredVendors")}
            </span>
            <div className="p-1 sm:p-1.5 rounded-lg bg-indigo-500/10 text-indigo-400 shrink-0">
              <Users className="h-3.5 w-3.5" />
            </div>
          </div>
          <div className="mt-1 sm:mt-1.5 flex items-baseline gap-1.5">
            <span className={`text-base sm:text-lg font-bold font-mono ${textHeading}`}>
              {summary.totalMerchants}
            </span>
            <span className="text-[10px] text-zinc-400">
              ({summary.sellersCount} {tr("sellersCount")} · {summary.suppliersCount} {tr("suppliersCount")})
            </span>
          </div>
          <p className="mt-1 text-[9.5px] sm:text-[10px] text-zinc-400 truncate">
            {tr("liveMerchantsInDb")}
          </p>
        </div>

        {/* Card 2: Gross Sales */}
        <div className={`p-2.5 sm:p-3 rounded-xl border ${cardBg} relative overflow-hidden backdrop-blur-xl transition-all hover:shadow-md`}>
          <div className="flex items-center justify-between">
            <span className={`text-[10.5px] sm:text-[11px] font-medium ${textMuted} truncate`}>
              {tr("grossSalesDb")}
            </span>
            <div className="p-1 sm:p-1.5 rounded-lg bg-cyan-500/10 text-cyan-400 shrink-0">
              <TrendingUp className="h-3.5 w-3.5" />
            </div>
          </div>
          <div className="mt-1 sm:mt-1.5">
            <span className="text-base sm:text-lg font-bold font-mono text-cyan-400">
              ETB {summary.totalGrossSales.toLocaleString()}
            </span>
          </div>
          <p className="mt-1 text-[9.5px] sm:text-[10px] text-zinc-400 truncate">
            {tr("exactSubtotalProducts")}
          </p>
        </div>

        {/* Card 3: Platform Commission (3.5%) */}
        <div className={`p-2.5 sm:p-3 rounded-xl border ${cardBg} relative overflow-hidden backdrop-blur-xl transition-all hover:shadow-md`}>
          <div className="flex items-center justify-between">
            <span className={`text-[10.5px] sm:text-[11px] font-medium ${textMuted} truncate`}>
              {tr("commissionPaid")}
            </span>
            <div className="p-1 sm:p-1.5 rounded-lg bg-violet-500/10 text-violet-400 shrink-0">
              <Percent className="h-3.5 w-3.5" />
            </div>
          </div>
          <div className="mt-1 sm:mt-1.5">
            <span className="text-base sm:text-lg font-bold font-mono text-violet-400">
              ETB {summary.totalCommission.toLocaleString()}
            </span>
          </div>
          <p className="mt-1 text-[9.5px] sm:text-[10px] text-zinc-400 truncate">
            {tr("takeRateDeducted")}
          </p>
        </div>

        {/* Card 4: Available Balance */}
        <div className={`p-2.5 sm:p-3 rounded-xl border ${cardBg} relative overflow-hidden backdrop-blur-xl transition-all hover:shadow-md`}>
          <div className="flex items-center justify-between">
            <span className={`text-[10.5px] sm:text-[11px] font-medium ${textMuted} truncate`}>
              {tr("netAvailableVault")}
            </span>
            <div className="p-1 sm:p-1.5 rounded-lg bg-emerald-500/10 text-emerald-400 shrink-0">
              <Wallet className="h-3.5 w-3.5" />
            </div>
          </div>
          <div className="mt-1 sm:mt-1.5">
            <span className="text-base sm:text-lg font-bold font-mono text-emerald-400">
              ETB {summary.totalAvailablePayout.toLocaleString()}
            </span>
          </div>
          <p className="mt-1 text-[9.5px] sm:text-[10px] text-zinc-400 truncate">
            {tr("readyToDisburse")}
          </p>
        </div>
      </div>

      {/* Search & Filter Toolbar */}
      <div className={`p-4 rounded-2xl border ${cardBg} space-y-3 backdrop-blur-xl`}>
        <div className="flex flex-col md:flex-row items-stretch md:items-center justify-between gap-3">
          {/* Search box */}
          <div className="relative flex-1">
            <Search className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-zinc-400" />
            <input
              type="text"
              placeholder={tr("searchPlaceholder")}
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              className={`w-full pl-10 pr-4 py-2 text-xs sm:text-sm rounded-xl border outline-none transition-all ${inputBg}`}
            />
            {searchQuery && (
              <button
                type="button"
                onClick={() => setSearchQuery("")}
                className="absolute right-3 top-1/2 -translate-y-1/2 text-zinc-400 hover:text-white"
              >
                <X className="h-4 w-4" />
              </button>
            )}
          </div>

          {/* Filter Tabs */}
          <div className="flex items-center gap-1.5 overflow-x-auto scrollbar-none rounded-xl border border-white/10 bg-black/30 p-1 text-xs">
            <button
              type="button"
              onClick={() => setRoleFilter("ALL")}
              className={`px-3 py-1.5 rounded-lg font-medium transition-all whitespace-nowrap cursor-pointer ${
                roleFilter === "ALL"
                  ? "bg-indigo-600 text-white shadow-md shadow-indigo-600/30"
                  : "text-zinc-400 hover:text-white hover:bg-white/5"
              }`}
            >
              {tr("allVendors")} ({merchants.length})
            </button>
            <button
              type="button"
              onClick={() => setRoleFilter("SELLER")}
              className={`px-3 py-1.5 rounded-lg font-medium transition-all whitespace-nowrap cursor-pointer ${
                roleFilter === "SELLER"
                  ? "bg-cyan-600 text-white shadow-md shadow-cyan-600/30"
                  : "text-zinc-400 hover:text-white hover:bg-white/5"
              }`}
            >
              {tr("sellers")} ({summary.sellersCount})
            </button>
            <button
              type="button"
              onClick={() => setRoleFilter("SUPPLIER")}
              className={`px-3 py-1.5 rounded-lg font-medium transition-all whitespace-nowrap cursor-pointer ${
                roleFilter === "SUPPLIER"
                  ? "bg-amber-600 text-white shadow-md shadow-amber-600/30"
                  : "text-zinc-400 hover:text-white hover:bg-white/5"
              }`}
            >
              {tr("suppliers")} ({summary.suppliersCount})
            </button>
            <button
              type="button"
              onClick={() => setRoleFilter("PAYOUT_READY")}
              className={`px-3 py-1.5 rounded-lg font-medium transition-all whitespace-nowrap cursor-pointer ${
                roleFilter === "PAYOUT_READY"
                  ? "bg-emerald-600 text-white shadow-md shadow-emerald-600/30"
                  : "text-zinc-400 hover:text-white hover:bg-white/5"
              }`}
            >
              {tr("payoutReady")}
            </button>
          </div>
        </div>
      </div>

      {/* Main Merchants Table with Mobile Horizontal Scroll Hint */}
      <div className={`rounded-2xl border ${cardBg} overflow-hidden backdrop-blur-xl shadow-2xl`}>
        {/* Mobile Swipe Guidance Banner */}
        <div className="flex items-center justify-between px-4 py-2 border-b border-white/5 bg-white/[0.02] text-[11px] text-zinc-400 sm:hidden">
          <span className="flex items-center gap-1.5">
            <ArrowRight className="h-3.5 w-3.5 text-indigo-400 animate-pulse" />
            {tr("swipeTableHint")}
          </span>
          <span className="font-mono text-indigo-300 font-semibold">{filteredMerchants.length} vendors</span>
        </div>

        {/* Horizontal Table Container */}
        <div className="overflow-x-auto min-h-[300px] scrollbar-thin">
          <table className="w-full text-left text-xs border-collapse min-w-[1180px]">
            <thead>
              <tr className={`border-b ${borderDivider} bg-black/40 text-zinc-400 font-medium`}>
                <th className="py-3.5 px-4">{tr("colMerchantShop")}</th>
                <th className="py-3.5 px-3">{tr("colRoleVerification")}</th>
                <th className="py-3.5 px-3 text-center">{tr("colListedProducts")}</th>
                <th className="py-3.5 px-3 text-center">{tr("colOrders")}</th>
                <th className="py-3.5 px-4 text-right">{tr("colSoldSales")}</th>
                <th className="py-3.5 px-4 text-right">{tr("colCommission")}</th>
                <th className="py-3.5 px-4 text-right">{tr("colNetBalance")}</th>
                <th className="py-3.5 px-4">{tr("colBankDestination")}</th>
                <th className="py-3.5 px-3 text-center">{tr("colActions")}</th>
              </tr>
            </thead>
            <tbody className={`divide-y ${borderDivider}`}>
              {loading ? (
                <tr>
                  <td colSpan={9} className="py-12 text-center text-zinc-400">
                    <div className="flex items-center justify-center gap-3">
                      <RefreshCw className="h-5 w-5 animate-spin text-indigo-400" />
                      <span>{tr("loadingRecords")}</span>
                    </div>
                  </td>
                </tr>
              ) : filteredMerchants.length === 0 ? (
                <tr>
                  <td colSpan={9} className="py-12 text-center text-zinc-400">
                    <div className="flex flex-col items-center justify-center gap-2">
                      <Store className="h-8 w-8 text-zinc-500" />
                      <p className="text-sm font-medium">{tr("noMerchantsFound")}</p>
                      <p className="text-xs text-zinc-500">{tr("tryDifferentSearch")}</p>
                    </div>
                  </td>
                </tr>
              ) : (
                filteredMerchants.map((merchant) => {
                  const isReady = merchant.availableBalance > 0;
                  const isSeller = merchant.role === "SELLER";
                  const isMenuOpen = activeMenuId === merchant.id;

                  return (
                    <tr key={merchant.id} className={`transition-colors ${hoverRowBg}`}>
                      {/* Merchant & Store Info */}
                      <td className="py-3.5 px-4">
                        <div className="flex items-center gap-3">
                          <div
                            className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-xl font-bold uppercase ${
                              isSeller
                                ? "bg-cyan-500/10 text-cyan-400 border border-cyan-500/20"
                                : "bg-amber-500/10 text-amber-400 border border-amber-500/20"
                            }`}
                          >
                            {merchant.shopName.slice(0, 2)}
                          </div>
                          <div className="min-w-0">
                            <div className="flex items-center gap-1.5">
                              <span className={`font-semibold ${textHeading} truncate max-w-[200px]`}>
                                {merchant.shopName}
                              </span>
                              {merchant.isVerifiedMerchant && (
                                <ShieldCheck className="h-4 w-4 text-emerald-400 shrink-0" />
                              )}
                            </div>
                            <div className="flex items-center gap-2 text-[11px] text-zinc-400">
                              <span>{merchant.fullName}</span>
                              <span>·</span>
                              <span className="font-mono">{merchant.phoneNumber}</span>
                            </div>
                          </div>
                        </div>
                      </td>

                      {/* Role & Verification */}
                      <td className="py-3.5 px-3">
                        <div className="space-y-1">
                          <span
                            className={`inline-flex items-center px-2 py-0.5 rounded-md text-[10px] font-semibold border ${
                              isSeller
                                ? "bg-cyan-500/10 text-cyan-300 border-cyan-500/30"
                                : "bg-amber-500/10 text-amber-300 border-amber-500/30"
                            }`}
                          >
                            {merchant.role}
                          </span>
                          <div className="text-[10px] text-zinc-400">
                            TIN: <span className="font-mono text-zinc-300">{merchant.tinNumber || "N/A"}</span>
                          </div>
                        </div>
                      </td>

                      {/* Listed Products from Catalog */}
                      <td className="py-3.5 px-3 text-center">
                        <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-white/5 border border-white/10 font-mono text-xs text-zinc-300">
                          <Package className="h-3 w-3 text-cyan-400" />
                          {merchant.listedProductsCount}
                        </span>
                      </td>

                      {/* Completed Orders Count */}
                      <td className="py-3.5 px-3 text-center">
                        <span className="inline-flex items-center justify-center min-w-[28px] px-2 py-0.5 rounded-full bg-white/5 border border-white/10 font-mono text-xs text-zinc-300">
                          {merchant.fulfilledOrdersCount}
                        </span>
                      </td>

                      {/* Sold Products Sales (Real Gross from DB) */}
                      <td className="py-3.5 px-4 text-right">
                        <span className="font-mono font-bold text-sm text-cyan-400">
                          ETB {merchant.grossSales.toLocaleString()}
                        </span>
                        <div className="text-[10px] text-zinc-400">Own Products Sold</div>
                      </td>

                      {/* Commission Paid (3.5% Deducted) */}
                      <td className="py-3.5 px-4 text-right">
                        <span className="font-mono font-semibold text-violet-400">
                          ETB {merchant.platformCommission.toLocaleString()}
                        </span>
                        <div className="text-[10px] text-zinc-400">3.5% Platform Fee</div>
                      </td>

                      {/* Net Available Balance */}
                      <td className="py-3.5 px-4 text-right">
                        <span
                          className={`font-mono font-bold text-sm ${
                            isReady ? "text-emerald-400" : "text-zinc-500"
                          }`}
                        >
                          ETB {merchant.availableBalance.toLocaleString()}
                        </span>
                        {isReady ? (
                          <div className="text-[10px] text-emerald-400 font-medium">Ready for Payout</div>
                        ) : (
                          <div className="text-[10px] text-zinc-500">Zero Balance</div>
                        )}
                      </td>

                      {/* Bank Destination */}
                      <td className="py-3.5 px-4">
                        <div className="space-y-0.5">
                          <div className="flex items-center gap-1.5 font-medium text-zinc-200">
                            <Landmark className="h-3.5 w-3.5 text-indigo-400 shrink-0" />
                            <span className="truncate max-w-[170px]">{merchant.bankName}</span>
                          </div>
                          <div className="flex items-center gap-2 text-[11px] font-mono text-zinc-400">
                            <span>{merchant.bankAccountNumber}</span>
                            <button
                              type="button"
                              onClick={() => copyToClipboard(merchant.bankAccountNumber, "Account number")}
                              className="text-zinc-500 hover:text-zinc-300"
                              title="Copy account number"
                            >
                              <Copy className="h-3 w-3" />
                            </button>
                          </div>
                          <div className="text-[10px] text-zinc-500 truncate max-w-[170px]">
                            {merchant.bankAccountHolderName}
                          </div>
                        </div>
                      </td>

                      {/* 3-Dots Action Dropdown */}
                      <td className="py-3.5 px-3 text-center relative">
                        <button
                          type="button"
                          onClick={() => setActiveMenuId(isMenuOpen ? null : merchant.id)}
                          className="p-2 rounded-xl border border-transparent hover:border-white/10 hover:bg-white/5 text-zinc-400 hover:text-white transition-all shadow-xs"
                          title="Actions menu"
                        >
                          <MoreVertical className="h-4 w-4" />
                        </button>

                        {/* Dropdown Menu */}
                        {isMenuOpen && (
                          <>
                            <div
                              className="fixed inset-0 z-40"
                              onClick={() => setActiveMenuId(null)}
                            />
                            <div
                              className="absolute right-2 mt-2 w-60 rounded-2xl border border-white/15 bg-[#121829] p-2 shadow-2xl shadow-black/90 z-50 text-left text-xs text-zinc-200 animate-in fade-in zoom-in-95"
                            >
                              {/* Option 1: Grant Withdrawal Clearance (Primary Action) */}
                              <button
                                type="button"
                                onClick={() => {
                                  setActiveMenuId(null);
                                  setPayoutMerchant(merchant);
                                  const suggest =
                                    merchant.pendingRequestAmount > 0
                                      ? merchant.pendingRequestAmount
                                      : merchant.deliveredNet > 0
                                      ? merchant.deliveredNet
                                      : merchant.escrowLocked;
                                  setTransferAmount(suggest);
                                  setIsDeliveryConfirmed(true);
                                }}
                                className={`flex items-center gap-2.5 w-full px-3 py-2.5 rounded-xl font-semibold transition-all cursor-pointer ${
                                  merchant.hasPendingRequest
                                    ? "bg-amber-500/20 text-amber-300 hover:bg-amber-500/30 border border-amber-500/40 shadow-md shadow-amber-500/20"
                                    : merchant.deliveredOrdersCount > 0
                                    ? "bg-emerald-500/15 text-emerald-300 hover:bg-emerald-500/25 border border-emerald-500/30 shadow-md shadow-emerald-500/20"
                                    : "text-zinc-300 hover:bg-white/5"
                                }`}
                              >
                                <ShieldCheck className="h-4 w-4 text-emerald-400 shrink-0" />
                                <div className="text-left">
                                  <div className="text-emerald-300 font-bold">
                                    {tr("grantWithdrawal")}
                                  </div>
                                  <div className="text-[10px] text-zinc-400 font-mono">
                                    {merchant.hasPendingRequest
                                      ? `ETB ${merchant.pendingRequestAmount.toLocaleString()} ${tr("pendingRequestBadge")}`
                                      : `${merchant.deliveredOrdersCount} ${tr("deliveredOrdersCount")}`}
                                  </div>
                                </div>
                              </button>

                              {/* Option 2: View Withdrawal & Grant History */}
                              <button
                                type="button"
                                onClick={() => handleOpenHistory(merchant)}
                                className="flex items-center gap-2.5 w-full px-3 py-2 rounded-xl hover:bg-white/5 text-zinc-300 hover:text-white transition-colors cursor-pointer"
                              >
                                <Clock className="h-3.5 w-3.5 text-cyan-400 shrink-0" />
                                <span>{tr("viewHistory")}</span>
                              </button>

                              <div className="my-1 border-t border-white/10" />

                              {/* Option 2: Copy Bank Details */}
                              <button
                                type="button"
                                onClick={() =>
                                  copyToClipboard(
                                    `${merchant.bankName} - ${merchant.bankAccountNumber} (${merchant.bankAccountHolderName})`,
                                    tr("copyBank")
                                  )
                                }
                                className="flex items-center gap-2.5 w-full px-3 py-2 rounded-xl hover:bg-white/5 text-zinc-300 hover:text-white transition-colors cursor-pointer"
                              >
                                <Copy className="h-3.5 w-3.5 text-zinc-400 shrink-0" />
                                <span>{tr("copyBank")}</span>
                              </button>

                              {/* Option 3: Inspect Merchant Profile */}
                              <button
                                type="button"
                                onClick={() => {
                                  setDetailMerchant(merchant);
                                  setActiveMenuId(null);
                                }}
                                className="flex items-center gap-2.5 w-full px-3 py-2 rounded-xl hover:bg-white/5 text-zinc-300 hover:text-white transition-colors cursor-pointer"
                              >
                                <FileText className="h-3.5 w-3.5 text-zinc-400 shrink-0" />
                                <span>{tr("viewProfile")}</span>
                              </button>

                              <div className="my-1 border-t border-white/10" />

                              {/* Option 4: Delete Supplier / Merchant */}
                              <button
                                type="button"
                                onClick={() => {
                                  setDeleteMerchant(merchant);
                                  setActiveMenuId(null);
                                }}
                                className="flex items-center gap-2.5 w-full px-3 py-2 rounded-xl hover:bg-rose-500/10 text-rose-400 hover:text-rose-300 transition-colors cursor-pointer"
                              >
                                <Trash2 className="h-3.5 w-3.5 text-rose-400 shrink-0" />
                                <span>{language === "am" ? "አቅራቢውን / ሻጩን ሰርዝ" : language === "om" ? "Dhiheessaa Balleessi" : language === "ti" ? "ኣቕራቢ ሰርዝ" : "Delete Supplier"}</span>
                              </button>
                            </div>
                          </>
                        )}
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* ── Prominent "Payment Successful!" Celebration Modal ── */}
      {successModalData && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/80 backdrop-blur-md animate-in fade-in">
          <div className="relative w-full max-w-lg rounded-3xl border border-emerald-500/40 bg-gradient-to-b from-[#0f1f1a] to-[#0a1220] shadow-[0_20px_60px_rgba(16,185,129,0.25)] text-zinc-100 p-6 sm:p-8 space-y-6 text-center animate-in zoom-in-95">
            {/* Top Navigation Bar with Back Button */}
            <div className="flex items-center justify-between pb-2 border-b border-white/10">
              <button
                type="button"
                onClick={handleBackToPayouts}
                className="flex items-center gap-1.5 px-3 py-1.5 rounded-xl border border-white/15 bg-white/5 hover:bg-white/10 text-xs text-zinc-200 hover:text-white transition-all cursor-pointer font-medium"
              >
                <ArrowLeft className="h-4 w-4 text-emerald-400" />
                <span>{tr("backToPayouts")}</span>
              </button>
              <span className="text-[10px] uppercase font-bold text-emerald-400 tracking-wider">
                MercatoX Settlement
              </span>
            </div>

            {/* Pulsing Glowing Checkmark Badge */}
            <div className="relative mx-auto flex h-20 w-20 items-center justify-center rounded-full bg-emerald-500/20 text-emerald-400 ring-8 ring-emerald-500/10 animate-in zoom-in">
              <CheckCircle2 className="h-10 w-10 text-emerald-400" />
            </div>

            {/* Title & Subtitle */}
            <div className="space-y-1">
              <h2 className="text-2xl font-black tracking-tight text-white">
                {tr("paymentSuccessfulTitle")}
              </h2>
              <p className="text-xs text-zinc-400">
                {tr("paymentSuccessfulSubtitle")}
              </p>
            </div>

            {/* Big Amount Transferred Display */}
            <div className="p-4 rounded-2xl border border-emerald-500/30 bg-emerald-500/10">
              <span className="text-xs uppercase tracking-wider text-emerald-300 font-bold block">
                {tr("transferredPayoutAmount")}
              </span>
              <span className="font-mono text-3xl font-extrabold text-white">
                ETB {successModalData.amount.toLocaleString()}
              </span>
            </div>

            {/* Balance & Destination Breakdown */}
            <div className="p-4 rounded-2xl border border-white/10 bg-black/40 text-xs text-left space-y-2.5">
              <div className="flex justify-between items-center py-1 border-b border-white/5">
                <span className="text-zinc-400">{tr("beneficiaryMerchant")}</span>
                <span className="font-semibold text-white">{successModalData.merchant}</span>
              </div>
              {successModalData.bankName && (
                <div className="flex justify-between items-center py-1 border-b border-white/5">
                  <span className="text-zinc-400">{tr("destinationAccount")}</span>
                  <span className="font-mono text-zinc-200">{successModalData.bankName} · {successModalData.bankAccountNumber}</span>
                </div>
              )}
              {successModalData.previousBalance !== undefined && (
                <div className="flex justify-between items-center py-1 border-b border-white/5">
                  <span className="text-zinc-400">{tr("previousAvailableBalance")}</span>
                  <span className="font-mono text-zinc-300">ETB {successModalData.previousBalance.toLocaleString()}</span>
                </div>
              )}
              <div className="flex justify-between items-center py-1 border-b border-white/5">
                <span className="text-zinc-400">{tr("deductedFromAccount")}</span>
                <span className="font-mono font-bold text-emerald-400">-ETB {successModalData.amount.toLocaleString()}</span>
              </div>
              {successModalData.remainingBalance !== undefined && (
                <div className="flex justify-between items-center py-2 bg-emerald-500/15 border border-emerald-500/30 px-3 rounded-xl">
                  <span className="text-emerald-300 font-bold">{tr("newRemainingBalance")}</span>
                  <span className="font-mono font-extrabold text-cyan-300 text-sm">ETB {successModalData.remainingBalance.toLocaleString()}</span>
                </div>
              )}
            </div>

            {/* Prominent Payment ID / Transaction Reference Box with Quick Copy */}
            <div className="p-3.5 rounded-2xl border border-emerald-500/30 bg-emerald-950/50 flex items-center justify-between text-left">
              <div className="space-y-0.5">
                <span className="text-[10px] uppercase font-bold text-emerald-400 block tracking-wider">
                  {tr("officialPaymentId")}
                </span>
                <span className="font-mono text-xs font-bold text-white select-all">
                  {successModalData.txRef}
                </span>
              </div>
              <button
                type="button"
                onClick={() => {
                  if (typeof navigator !== "undefined" && navigator.clipboard) {
                    navigator.clipboard.writeText(successModalData.txRef);
                    toast.success(tr("idCopied"));
                  }
                }}
                className="px-3 py-1.5 rounded-lg bg-emerald-500/20 hover:bg-emerald-500/30 text-emerald-300 text-xs font-semibold flex items-center gap-1.5 transition-colors border border-emerald-500/30 cursor-pointer"
              >
                <Copy className="h-3.5 w-3.5" />
                <span>{tr("copyId")}</span>
              </button>
            </div>

            {/* Email Dispatch Notice */}
            <div className="p-3.5 rounded-xl border border-white/10 bg-white/[0.03] text-xs text-left space-y-1.5">
              <span className="font-semibold text-emerald-300 flex items-center gap-1.5 text-xs">
                <Mail className="h-3.5 w-3.5" />
                {tr("emailStatementsDispatched")}
              </span>
              <p className="text-[11px] text-zinc-300">
                1. <strong>{tr("emailToMerchant")}:</strong> {successModalData.email || "Registered email"}
              </p>
              <p className="text-[11px] text-zinc-300">
                2. <strong>{tr("emailToAdmin")}:</strong> muradsada8@gmail.com
              </p>
            </div>

            {/* Action Buttons: Back to Sellers/Suppliers & View Updated Balances */}
            <div className="flex flex-col sm:flex-row items-center gap-3 pt-2">
              <button
                type="button"
                onClick={handleBackToPayouts}
                className="w-full sm:flex-1 py-3.5 px-4 rounded-xl border border-emerald-500/40 bg-emerald-500/10 hover:bg-emerald-500/20 text-emerald-300 font-bold text-xs sm:text-sm flex items-center justify-center gap-2 transition-all cursor-pointer"
              >
                <ArrowLeft className="h-4 w-4" />
                <span>{tr("backToPayouts")}</span>
              </button>
              <button
                type="button"
                onClick={handleBackToPayouts}
                className="w-full sm:flex-1 py-3.5 px-4 rounded-xl bg-gradient-to-r from-emerald-600 to-teal-600 hover:from-emerald-500 hover:to-teal-500 text-white font-bold text-xs sm:text-sm shadow-lg shadow-emerald-600/30 transition-all cursor-pointer flex items-center justify-center gap-2"
              >
                <CheckCircle2 className="h-4 w-4" />
                <span>{tr("viewUpdatedBalances")}</span>
              </button>
            </div>
          </div>
        </div>
      )}

      {/* ── Grant Withdrawal Clearance Modal (Delivery Verification) ── */}
      {payoutMerchant && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-6 bg-black/80 backdrop-blur-md overflow-y-auto animate-in fade-in">
          <div className="relative w-full max-w-xl max-h-[92vh] flex flex-col rounded-2xl border border-white/15 bg-[#0f172a] shadow-2xl text-zinc-100 my-auto animate-in zoom-in-95 overflow-hidden">
            {/* Pinned Modal Header */}
            <div className="p-5 border-b border-white/10 flex items-start justify-between bg-[#131b31] shrink-0">
              <div>
                <span className="inline-flex items-center px-2 py-0.5 rounded-md text-[10px] font-semibold bg-emerald-500/10 text-emerald-400 border border-emerald-500/30">
                  {payoutMerchant.role} {tr("grantWithdrawal")}
                </span>
                <h3 className="text-lg font-bold text-white mt-1">
                  {tr("modalGrantTitle")}
                </h3>
                <p className="text-xs text-zinc-400 mt-0.5">
                  {tr("beneficiaryMerchant")} <span className="font-semibold text-white">{payoutMerchant.shopName}</span> (
                  {payoutMerchant.fullName})
                </p>
              </div>
              <button
                type="button"
                onClick={() => setPayoutMerchant(null)}
                className="p-1.5 rounded-xl text-zinc-400 hover:text-white hover:bg-white/10 transition-colors cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            {/* Scrollable Modal Content Body */}
            <div className="p-5 sm:p-6 overflow-y-auto flex-1 space-y-4 scrollbar-thin">
              {/* Delivery Gating Notice */}
              <div className="p-3.5 rounded-xl border border-indigo-500/30 bg-indigo-500/10 text-xs text-indigo-200 leading-relaxed">
                {tr("modalGrantSubtitle")}
              </div>

              {/* Pending Request Alert */}
              {payoutMerchant.hasPendingRequest && (
                <div className="p-3 rounded-xl border border-amber-500/40 bg-amber-500/15 flex items-center justify-between text-xs text-amber-200">
                  <div className="flex items-center gap-2">
                    <AlertTriangle className="h-4 w-4 text-amber-400 shrink-0" />
                    <span>
                      {tr("pendingWithdrawalRequest")}: <strong>ETB {payoutMerchant.pendingRequestAmount.toLocaleString()}</strong>
                    </span>
                  </div>
                  <button
                    type="button"
                    onClick={() => setTransferAmount(payoutMerchant.pendingRequestAmount)}
                    className="px-2.5 py-1 rounded-lg text-[10.5px] font-bold bg-amber-500/20 hover:bg-amber-500/30 text-amber-300 border border-amber-500/40 cursor-pointer"
                  >
                    Match Request
                  </button>
                </div>
              )}

              {/* Delivery Status Summary Grid */}
              <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 text-xs">
                <div className="p-2.5 rounded-xl border border-white/10 bg-black/40">
                  <span className="text-[10px] text-zinc-400 block">{tr("deliveredOrdersCount")}</span>
                  <span className="font-mono font-bold text-emerald-400 text-sm">
                    {payoutMerchant.deliveredOrdersCount} / {payoutMerchant.fulfilledOrdersCount}
                  </span>
                </div>
                <div className="p-2.5 rounded-xl border border-white/10 bg-black/40">
                  <span className="text-[10px] text-zinc-400 block">{tr("deliveredNetSales")}</span>
                  <span className="font-mono font-bold text-cyan-400 text-sm">
                    ETB {payoutMerchant.deliveredNet.toLocaleString()}
                  </span>
                </div>
                <div className="p-2.5 rounded-xl border border-amber-500/30 bg-amber-500/10">
                  <span className="text-[10px] text-amber-300 block">{tr("escrowLocked")}</span>
                  <span className="font-mono font-bold text-amber-300 text-sm">
                    ETB {payoutMerchant.escrowLocked.toLocaleString()}
                  </span>
                </div>
                <div className="p-2.5 rounded-xl border border-emerald-500/30 bg-emerald-500/10">
                  <span className="text-[10px] text-emerald-300 block">Current Withdrawable</span>
                  <span className="font-mono font-bold text-emerald-400 text-sm">
                    ETB {payoutMerchant.availableBalance.toLocaleString()}
                  </span>
                </div>
              </div>

              {/* Grant Amount Input Box */}
              <div className="space-y-2">
                <label className="block text-xs font-semibold text-zinc-200">
                  {tr("grantAmount")}
                </label>
                <div className="relative">
                  <span className="absolute left-3.5 top-1/2 -translate-y-1/2 text-xs font-mono font-bold text-zinc-400">
                    ETB
                  </span>
                  <input
                    type="number"
                    min="1"
                    step="any"
                    value={transferAmount || ""}
                    onChange={(e) => setTransferAmount(Number(e.target.value) || 0)}
                    className="w-full pl-14 pr-4 py-3 rounded-xl border border-white/20 bg-black/60 text-white font-mono text-base font-bold outline-none focus:border-emerald-500 shadow-inner"
                    placeholder="0.00"
                  />
                </div>

                {/* Quick Shortcuts */}
                <div className="flex items-center gap-2 pt-1 flex-wrap">
                  {payoutMerchant.deliveredNet > 0 && (
                    <button
                      type="button"
                      onClick={() => setTransferAmount(payoutMerchant.deliveredNet)}
                      className="px-3 py-1.5 rounded-lg border border-emerald-500/30 bg-emerald-500/10 text-xs font-mono font-semibold text-emerald-300 hover:bg-emerald-500/20 transition-all cursor-pointer"
                    >
                      {tr("grantAllDelivered")} (ETB {payoutMerchant.deliveredNet.toLocaleString()})
                    </button>
                  )}
                  {payoutMerchant.escrowLocked > 0 && (
                    <button
                      type="button"
                      onClick={() => setTransferAmount(payoutMerchant.escrowLocked)}
                      className="px-3 py-1.5 rounded-lg border border-white/10 bg-white/5 text-xs font-mono font-medium text-zinc-300 hover:bg-white/10 transition-all cursor-pointer"
                    >
                      Full Escrow (ETB {payoutMerchant.escrowLocked.toLocaleString()})
                    </button>
                  )}
                </div>
              </div>

              {/* Transfer Notes */}
              <div>
                <label className="block text-xs font-medium text-zinc-300 mb-1">
                  Clearance Audit Notes
                </label>
                <input
                  type="text"
                  value={transferNotes}
                  onChange={(e) => setTransferNotes(e.target.value)}
                  className="w-full px-3.5 py-2.5 rounded-xl border border-white/10 bg-black/40 text-xs text-white outline-none focus:border-indigo-500"
                  placeholder="e.g. Admin verified delivery receipt to customer"
                />
              </div>

              {/* Mandatory Delivery Verification Checkbox */}
              <div className="p-3.5 rounded-xl border border-emerald-500/40 bg-emerald-500/10 flex items-start gap-2.5">
                <input
                  type="checkbox"
                  id="confirmDelivery"
                  checked={isDeliveryConfirmed}
                  onChange={(e) => setIsDeliveryConfirmed(e.target.checked)}
                  className="mt-0.5 h-4 w-4 rounded accent-emerald-500 cursor-pointer"
                />
                <label htmlFor="confirmDelivery" className="text-xs text-zinc-200 cursor-pointer font-medium leading-relaxed">
                  {tr("confirmDeliveryCheckbox")}
                </label>
              </div>
            </div>

            {/* Pinned Modal Footer */}
            <div className="p-4 border-t border-white/10 flex items-center justify-end gap-3 bg-[#0d1424] shrink-0">
              <button
                type="button"
                onClick={() => setPayoutMerchant(null)}
                disabled={isTransferring}
                className="px-4 py-2.5 rounded-xl border border-white/10 bg-white/5 text-xs font-medium text-zinc-300 hover:bg-white/10 transition-colors cursor-pointer"
              >
                {tr("cancel")}
              </button>
              <button
                type="button"
                onClick={handleExecuteGrant}
                disabled={isTransferring || transferAmount <= 0 || !isDeliveryConfirmed}
                className="flex items-center gap-2 px-5 py-2.5 rounded-xl bg-gradient-to-r from-emerald-600 to-teal-600 hover:from-emerald-500 hover:to-teal-500 text-white text-xs font-bold shadow-lg shadow-emerald-600/30 disabled:opacity-50 transition-all cursor-pointer"
              >
                {isTransferring ? (
                  <>
                    <RefreshCw className="h-4 w-4 animate-spin" />
                    <span>Granting Clearance...</span>
                  </>
                ) : (
                  <>
                    <ShieldCheck className="h-4 w-4" />
                    <span>
                      Grant Clearance (ETB {transferAmount.toLocaleString()})
                    </span>
                  </>
                )}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* ── Merchant Withdrawal & Grant History Modal ── */}
      {historyMerchant && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-4 bg-black/80 backdrop-blur-md animate-in fade-in"
          onClick={() => setHistoryMerchant(null)}
        >
          <div
            className="relative w-full max-w-3xl max-h-[90vh] overflow-y-auto rounded-3xl border border-white/15 bg-[#0f1523] shadow-2xl text-zinc-100 p-5 sm:p-6 space-y-4"
            onClick={(e) => e.stopPropagation()}
          >
            {/* Header */}
            <div className="flex items-start justify-between border-b border-white/10 pb-3">
              <div>
                <div className="flex items-center gap-2 flex-wrap">
                  <h3 className="text-base font-bold text-white flex items-center gap-2">
                    <Clock className="h-5 w-5 text-cyan-400" />
                    {tr("modalHistoryTitle")}
                  </h3>
                  <span className="px-2 py-0.5 rounded-full text-[10.5px] font-bold bg-indigo-500/20 text-indigo-300 border border-indigo-500/30">
                    {historyMerchant.role}
                  </span>
                </div>
                <p className="text-xs text-zinc-400 mt-1">
                  {historyMerchant.shopName} ({historyMerchant.fullName}) • {historyMerchant.phoneNumber}
                </p>
              </div>
              <button
                type="button"
                onClick={() => setHistoryMerchant(null)}
                className="p-1.5 rounded-xl text-zinc-400 hover:text-white hover:bg-white/10 transition-colors cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            {/* Financial Overview Badges */}
            <div className="grid grid-cols-2 sm:grid-cols-4 gap-2.5 text-xs">
              <div className="p-3 rounded-xl border border-indigo-500/30 bg-indigo-500/10">
                <div className="text-[10px] text-indigo-300 font-medium">Admin Granted</div>
                <div className="text-base font-bold font-mono text-white mt-0.5">
                  ETB {historyMerchant.adminGrantedBalance.toLocaleString()}
                </div>
              </div>

              <div className="p-3 rounded-xl border border-cyan-500/30 bg-cyan-500/10">
                <div className="text-[10px] text-cyan-300 font-medium">Total Withdrawn</div>
                <div className="text-base font-bold font-mono text-white mt-0.5">
                  ETB {historyMerchant.totalPaidOut.toLocaleString()}
                </div>
              </div>

              <div className="p-3 rounded-xl border border-emerald-500/30 bg-emerald-500/10">
                <div className="text-[10px] text-emerald-300 font-medium">Available to Withdraw</div>
                <div className="text-base font-bold font-mono text-emerald-400 mt-0.5">
                  ETB {historyMerchant.availableBalance.toLocaleString()}
                </div>
              </div>

              <div className="p-3 rounded-xl border border-amber-500/30 bg-amber-500/10">
                <div className="text-[10px] text-amber-300 font-medium">Escrow Locked</div>
                <div className="text-base font-bold font-mono text-amber-400 mt-0.5">
                  ETB {historyMerchant.escrowLocked.toLocaleString()}
                </div>
              </div>
            </div>

            {/* Tabs */}
            <div className="flex items-center gap-2 border-b border-white/10 pb-2">
              <button
                type="button"
                onClick={() => setHistoryTab("withdrawals")}
                className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-all cursor-pointer flex items-center gap-1.5 ${
                  historyTab === "withdrawals"
                    ? "bg-cyan-500/20 text-cyan-300 border border-cyan-500/40"
                    : "text-zinc-400 hover:text-white"
                }`}
              >
                <Wallet className="h-3.5 w-3.5" />
                <span>{tr("tabWithdrawals")}</span>
                <span className="px-1.5 py-0.2 rounded-full text-[10px] bg-white/10">
                  {merchantHistory?.withdrawals.length || 0}
                </span>
              </button>

              <button
                type="button"
                onClick={() => setHistoryTab("grants")}
                className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-all cursor-pointer flex items-center gap-1.5 ${
                  historyTab === "grants"
                    ? "bg-indigo-500/20 text-indigo-300 border border-indigo-500/40"
                    : "text-zinc-400 hover:text-white"
                }`}
              >
                <ShieldCheck className="h-3.5 w-3.5" />
                <span>{tr("tabGrants")}</span>
                <span className="px-1.5 py-0.2 rounded-full text-[10px] bg-white/10">
                  {merchantHistory?.grants.length || 0}
                </span>
              </button>

              <button
                type="button"
                onClick={() => setHistoryTab("requests")}
                className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-all cursor-pointer flex items-center gap-1.5 ${
                  historyTab === "requests"
                    ? "bg-amber-500/20 text-amber-300 border border-amber-500/40"
                    : "text-zinc-400 hover:text-white"
                }`}
              >
                <Clock className="h-3.5 w-3.5" />
                <span>{tr("tabRequests")}</span>
                <span className="px-1.5 py-0.2 rounded-full text-[10px] bg-white/10">
                  {merchantHistory?.requests.length || 0}
                </span>
              </button>
            </div>

            {/* Tab Contents */}
            {isLoadingHistory ? (
              <div className="py-12 text-center text-zinc-400 space-y-2">
                <RefreshCw className="h-6 w-6 animate-spin text-cyan-400 mx-auto" />
                <p className="text-xs">Loading transaction history...</p>
              </div>
            ) : historyTab === "withdrawals" ? (
              <div className="space-y-2">
                {(!merchantHistory || merchantHistory.withdrawals.length === 0) ? (
                  <div className="py-8 text-center text-xs text-zinc-500">
                    {tr("noHistoryFound")}
                  </div>
                ) : (
                  <div className="overflow-x-auto rounded-xl border border-white/10 bg-black/20">
                    <table className="w-full text-left border-collapse text-xs">
                      <thead>
                        <tr className="border-b border-white/10 bg-white/[0.02] text-[10.5px] font-bold text-zinc-400 uppercase">
                          <th className="py-2.5 px-3">{tr("colDateTime")}</th>
                          <th className="py-2.5 px-3">{tr("colTxRef")}</th>
                          <th className="py-2.5 px-3">{tr("colBankDestination")}</th>
                          <th className="py-2.5 px-3 text-right">{tr("colWithdrawnAmount")}</th>
                          <th className="py-2.5 px-3 text-right">{tr("colRemainingBalance")}</th>
                          <th className="py-2.5 px-3 text-center">Status</th>
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-white/5">
                        {merchantHistory.withdrawals.map((w) => (
                          <tr key={w.id || w.txRef} className="hover:bg-white/[0.02]">
                            <td className="py-2.5 px-3 text-zinc-300">
                              {new Date(w.createdAt).toLocaleString()}
                            </td>
                            <td className="py-2.5 px-3 font-mono text-[11px] text-cyan-300">
                              {w.txRef}
                            </td>
                            <td className="py-2.5 px-3 text-zinc-200">
                              <div>{w.destination}</div>
                              {w.accountNumber && (
                                <div className="text-[10px] text-zinc-500 font-mono">
                                  {w.accountNumber}
                                </div>
                              )}
                            </td>
                            <td className="py-2.5 px-3 text-right font-mono font-bold text-cyan-300">
                              ETB {Number(w.amount).toLocaleString()}
                            </td>
                            <td className="py-2.5 px-3 text-right font-mono font-bold text-emerald-400">
                              ETB {Number(w.remainingBalance || 0).toLocaleString()}
                            </td>
                            <td className="py-2.5 px-3 text-center">
                              <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded text-[10px] font-bold bg-emerald-500/15 text-emerald-300 border border-emerald-500/30">
                                <CheckCircle2 className="h-3 w-3" /> Completed
                              </span>
                            </td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}
              </div>
            ) : historyTab === "grants" ? (
              <div className="space-y-2">
                {(!merchantHistory || merchantHistory.grants.length === 0) ? (
                  <div className="py-8 text-center text-xs text-zinc-500">
                    {tr("noHistoryFound")}
                  </div>
                ) : (
                  <div className="overflow-x-auto rounded-xl border border-white/10 bg-black/20">
                    <table className="w-full text-left border-collapse text-xs">
                      <thead>
                        <tr className="border-b border-white/10 bg-white/[0.02] text-[10.5px] font-bold text-zinc-400 uppercase">
                          <th className="py-2.5 px-3">{tr("colDateTime")}</th>
                          <th className="py-2.5 px-3">{tr("colTxRef")}</th>
                          <th className="py-2.5 px-3 text-right">{tr("colGrantedAmount")}</th>
                          <th className="py-2.5 px-3">Notes / Purpose</th>
                          <th className="py-2.5 px-3 text-center">Delivery Status</th>
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-white/5">
                        {merchantHistory.grants.map((g) => (
                          <tr key={g.id || g.txRef} className="hover:bg-white/[0.02]">
                            <td className="py-2.5 px-3 text-zinc-300">
                              {new Date(g.createdAt).toLocaleString()}
                            </td>
                            <td className="py-2.5 px-3 font-mono text-[11px] text-indigo-300">
                              {g.txRef}
                            </td>
                            <td className="py-2.5 px-3 text-right font-mono font-bold text-emerald-400">
                              ETB {Number(g.amount).toLocaleString()}
                            </td>
                            <td className="py-2.5 px-3 text-zinc-400 text-[11px]">
                              {g.notes || "Admin delivery verified clearance"}
                            </td>
                            <td className="py-2.5 px-3 text-center">
                              <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded text-[10px] font-bold bg-indigo-500/15 text-indigo-300 border border-indigo-500/30">
                                <ShieldCheck className="h-3 w-3" /> Verified
                              </span>
                            </td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}
              </div>
            ) : (
              <div className="space-y-2">
                {(!merchantHistory || merchantHistory.requests.length === 0) ? (
                  <div className="py-8 text-center text-xs text-zinc-500">
                    {tr("noHistoryFound")}
                  </div>
                ) : (
                  <div className="overflow-x-auto rounded-xl border border-white/10 bg-black/20">
                    <table className="w-full text-left border-collapse text-xs">
                      <thead>
                        <tr className="border-b border-white/10 bg-white/[0.02] text-[10.5px] font-bold text-zinc-400 uppercase">
                          <th className="py-2.5 px-3">{tr("colDateTime")}</th>
                          <th className="py-2.5 px-3 text-right">Requested Amount</th>
                          <th className="py-2.5 px-3">Destination</th>
                          <th className="py-2.5 px-3 text-center">Status</th>
                          <th className="py-2.5 px-3 text-center">Action</th>
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-white/5">
                        {merchantHistory.requests.map((r) => (
                          <tr key={r.id || r.txRef} className="hover:bg-white/[0.02]">
                            <td className="py-2.5 px-3 text-zinc-300">
                              {new Date(r.createdAt).toLocaleString()}
                            </td>
                            <td className="py-2.5 px-3 text-right font-mono font-bold text-amber-400">
                              ETB {Number(r.amount).toLocaleString()}
                            </td>
                            <td className="py-2.5 px-3 text-zinc-200">
                              {r.destination || "Telebirr"}
                            </td>
                            <td className="py-2.5 px-3 text-center">
                              <span
                                className={`inline-flex items-center gap-1 px-2 py-0.5 rounded text-[10px] font-bold border ${
                                  r.status === "GRANTED"
                                    ? "bg-emerald-500/15 text-emerald-300 border-emerald-500/30"
                                    : "bg-amber-500/15 text-amber-300 border-amber-500/30"
                                }`}
                              >
                                {r.status}
                              </span>
                            </td>
                            <td className="py-2.5 px-3 text-center">
                              {r.status === "REQUESTED" && (
                                <button
                                  type="button"
                                  onClick={() => {
                                    setHistoryMerchant(null);
                                    setPayoutMerchant(historyMerchant);
                                    setTransferAmount(Number(r.amount));
                                    setIsDeliveryConfirmed(true);
                                  }}
                                  className="px-2.5 py-1 rounded-lg text-[10.5px] font-bold bg-emerald-500/20 text-emerald-300 hover:bg-emerald-500/30 border border-emerald-500/40 transition-all cursor-pointer"
                                >
                                  Grant This
                                </button>
                              )}
                            </td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}
              </div>
            )}
          </div>
        </div>
      )}

      {/* ── Merchant Full Profile Inspector Modal ── */}
      {detailMerchant && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/75 backdrop-blur-md animate-in fade-in">
          <div className="relative w-full max-w-lg rounded-2xl border border-white/15 bg-[#0f172a] shadow-2xl p-6 text-zinc-100 space-y-5 animate-in zoom-in-95">
            <div className="flex items-start justify-between">
              <div>
                <span className="inline-flex items-center px-2 py-0.5 rounded-md text-[10px] font-semibold bg-indigo-500/10 text-indigo-400 border border-indigo-500/30">
                  {detailMerchant.role} PROFILE
                </span>
                <h3 className="text-lg font-bold text-white mt-1">{detailMerchant.shopName}</h3>
                <p className="text-xs text-zinc-400">{detailMerchant.businessType}</p>
              </div>
              <button
                type="button"
                onClick={() => setDetailMerchant(null)}
                className="p-1 rounded-lg text-zinc-400 hover:text-white hover:bg-white/10 cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="grid grid-cols-2 gap-3 text-xs">
              <div className="p-3 rounded-xl border border-white/10 bg-white/[0.02]">
                <span className="text-zinc-400 block text-[11px]">{tr("contactPerson")}</span>
                <span className="font-semibold text-white">{detailMerchant.fullName}</span>
              </div>
              <div className="p-3 rounded-xl border border-white/10 bg-white/[0.02]">
                <span className="text-zinc-400 block text-[11px]">{tr("phoneNumber")}</span>
                <span className="font-mono font-semibold text-white">{detailMerchant.phoneNumber}</span>
              </div>
              <div className="p-3 rounded-xl border border-white/10 bg-white/[0.02]">
                <span className="text-zinc-400 block text-[11px]">{tr("emailAddress")}</span>
                <span className="font-mono text-zinc-200 truncate block">{detailMerchant.email || "N/A"}</span>
              </div>
              <div className="p-3 rounded-xl border border-white/10 bg-white/[0.02]">
                <span className="text-zinc-400 block text-[11px]">{tr("tinNumber")}</span>
                <span className="font-mono font-semibold text-indigo-400">{detailMerchant.tinNumber || "N/A"}</span>
              </div>
              <div className="p-3 rounded-xl border border-white/10 bg-white/[0.02]">
                <span className="text-zinc-400 block text-[11px]">{tr("location")}</span>
                <span className="text-white">{detailMerchant.city}, {detailMerchant.subCity || "Mercato"}</span>
              </div>
              <div className="p-3 rounded-xl border border-white/10 bg-white/[0.02]">
                <span className="text-zinc-400 block text-[11px]">{tr("kycStatus")}</span>
                <span className="font-semibold text-emerald-400">{detailMerchant.merchantKycStatus}</span>
              </div>
            </div>

            <div className="p-4 rounded-xl border border-indigo-500/30 bg-indigo-500/10 space-y-2 text-xs">
              <span className="font-semibold text-indigo-300 block">{tr("payoutDestination")}</span>
              <div className="text-white font-medium">{detailMerchant.bankName}</div>
              <div className="font-mono text-zinc-300">Account: {detailMerchant.bankAccountNumber}</div>
              <div className="text-zinc-400">Account Holder: {detailMerchant.bankAccountHolderName}</div>
            </div>

            <div className="grid grid-cols-3 gap-2 p-3 rounded-xl border border-white/10 bg-black/40 text-xs text-center">
              <div>
                <span className="text-zinc-400 block text-[10px]">{tr("listedProducts")}</span>
                <strong className="text-white font-mono">{detailMerchant.listedProductsCount}</strong>
              </div>
              <div>
                <span className="text-zinc-400 block text-[10px]">{tr("soldSalesDb")}</span>
                <strong className="text-cyan-400 font-mono">ETB {detailMerchant.grossSales.toLocaleString()}</strong>
              </div>
              <div>
                <span className="text-zinc-400 block text-[10px]">{tr("availablePayout")}</span>
                <strong className="text-emerald-400 font-mono">ETB {detailMerchant.availableBalance.toLocaleString()}</strong>
              </div>
            </div>

            <div className="flex items-center justify-end gap-3 pt-2">
              <button
                type="button"
                onClick={() => setDetailMerchant(null)}
                className="px-4 py-2 rounded-xl border border-white/10 bg-white/5 text-xs text-zinc-300 hover:bg-white/10 cursor-pointer"
              >
                {tr("close")}
              </button>
              <button
                type="button"
                onClick={() => {
                  const m = detailMerchant;
                  setDetailMerchant(null);
                  handleOpenPayout(m);
                }}
                className="flex items-center gap-2 px-4 py-2 rounded-xl bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-bold shadow-md shadow-emerald-600/30 cursor-pointer"
              >
                <Send className="h-3.5 w-3.5" />
                <span>{tr("initiatePayout")}</span>
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Delete Confirmation Modal */}
      {deleteMerchant && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/80 backdrop-blur-xs animate-in fade-in">
          <div className="relative w-full max-w-md rounded-2xl border border-rose-500/30 bg-[#121829] p-6 space-y-4 shadow-2xl shadow-rose-950/40 text-zinc-100 animate-in zoom-in-95">
            <div className="flex items-start gap-3">
              <div className="p-2.5 rounded-xl bg-rose-500/15 text-rose-400 shrink-0 border border-rose-500/30">
                <Trash2 className="h-5 w-5" />
              </div>
              <div className="space-y-1">
                <h3 className="text-base font-bold text-white">
                  {language === "am"
                    ? "አቅራቢውን በቋሚነት ሰርዝ"
                    : language === "om"
                    ? "Dhiheessaa Balleessi"
                    : language === "ti"
                    ? "ኣቕራቢ ብቀዋምነት ሰርዝ"
                    : "Permanently Delete Supplier"}
                </h3>
                <p className="text-xs text-zinc-400">
                  {language === "am"
                    ? "ይህን የአቅራቢ መለያ በቋሚነት መሰረዝ ይፈልጋሉ? ይህ እርምጃ አቅራቢውን ከዳታቤዝ ሙሉ በሙሉ ያስወግዳል፤ ሊመለስ አይችልም።"
                    : "Are you sure you want to permanently delete this merchant account? This action cannot be undone."}
                </p>
              </div>
            </div>

            <div className="p-3.5 rounded-xl border border-white/10 bg-black/40 text-xs space-y-1.5">
              <div className="flex justify-between">
                <span className="text-zinc-400">{language === "am" ? "የድርጅት ስም" : "Shop Name"}:</span>
                <span className="font-semibold text-white">{deleteMerchant.shopName || deleteMerchant.fullName}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-zinc-400">{language === "am" ? "ሚና" : "Role"}:</span>
                <span className="font-semibold text-emerald-400">{deleteMerchant.role}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-zinc-400">{language === "am" ? "ኢሜይል / ስልክ" : "Contact"}:</span>
                <span className="text-zinc-300">{deleteMerchant.email || deleteMerchant.phoneNumber || "—"}</span>
              </div>
            </div>

            <div className="flex items-center justify-end gap-2.5 pt-2">
              <button
                type="button"
                disabled={isDeletingMerchant}
                onClick={() => setDeleteMerchant(null)}
                className="px-4 py-2 rounded-xl text-xs font-medium border border-white/10 bg-white/5 hover:bg-white/10 text-zinc-300 transition-colors cursor-pointer"
              >
                {language === "am" ? "ተመለስ" : "Cancel"}
              </button>
              <button
                type="button"
                disabled={isDeletingMerchant}
                onClick={async () => {
                  if (!deleteMerchant) return;
                  setIsDeletingMerchant(true);
                  try {
                    const res = await fetch(
                      `/api/admin/sellers-suppliers?id=${encodeURIComponent(deleteMerchant.id)}&userId=${encodeURIComponent(deleteMerchant.userId)}`,
                      { method: "DELETE" }
                    );
                    if (!res.ok) throw new Error("Failed to delete record");
                    setMerchants((prev) =>
                      prev.filter((m) => m.id !== deleteMerchant.id && m.userId !== deleteMerchant.userId)
                    );
                    toast.success(`${deleteMerchant.shopName || deleteMerchant.fullName} removed.`);
                    setDeleteMerchant(null);
                  } catch (err: any) {
                    toast.error(err.message || "Failed to delete supplier");
                  } finally {
                    setIsDeletingMerchant(false);
                  }
                }}
                className="flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs font-semibold bg-rose-600 hover:bg-rose-500 text-white shadow-lg shadow-rose-600/30 transition-all cursor-pointer disabled:opacity-50"
              >
                {isDeletingMerchant ? (
                  <>
                    <RefreshCw className="h-3.5 w-3.5 animate-spin" />
                    <span>{language === "am" ? "በመሰረዝ ላይ..." : "Deleting..."}</span>
                  </>
                ) : (
                  <>
                    <Trash2 className="h-3.5 w-3.5" />
                    <span>{language === "am" ? "ሰርዝ" : "Delete"}</span>
                  </>
                )}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
