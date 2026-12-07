"use client";

import React, { useState, useEffect, useMemo } from "react";
import {
  TrendingUp,
  Wallet,
  Clock,
  ShoppingCart,
  FileQuestion,
  FileText,
  Package,
  Plus,
  ArrowUpRight,
  ArrowRight,
  ChevronRight,
  Star,
  CheckCircle2,
  AlertTriangle,
  ExternalLink,
  BarChart3,
  ShieldCheck,
  RotateCcw,
} from "lucide-react";
import { PageHeader } from "../shared/page-header";
import { useSupplierStore } from "@/store/supplier-store";
import { useTranslation } from "@/store/language-store";
import {
  DASHBOARD_TRANSLATIONS,
  type DashboardTranslationDictionary,
} from "@/lib/i18n/dashboard-translations";

export function SupplierDashboardView() {
  const { language } = useTranslation();

  const tr = (key: keyof DashboardTranslationDictionary, params?: Record<string, string | number>): string => {
    const dict = DASHBOARD_TRANSLATIONS[language] || DASHBOARD_TRANSLATIONS.en;
    let text = dict[key] || DASHBOARD_TRANSLATIONS.en[key] || key;
    if (params) {
      Object.entries(params).forEach(([k, v]) => {
        text = text.replace(new RegExp(`\\{${k}\\}`, "g"), String(v));
      });
    }
    return text;
  };
  const {
    profile,
    products,
    orders,
    rfqs,
    quotations,
    transactions,
    fetchProducts,
    fetchOrders,
    fetchRFQs,
    fetchQuotations,
    fetchNegotiations,
    fetchTransactions,
    setActiveTab,
    setSubView,
    openModal,
  } = useSupplierStore();

  const [adminMerchantProfile, setAdminMerchantProfile] = useState<any>(null);

  useEffect(() => {
    fetchProducts();
    fetchOrders();
    fetchRFQs();
    fetchQuotations();
    fetchNegotiations();
    fetchTransactions();
  }, [fetchProducts, fetchOrders, fetchRFQs, fetchQuotations, fetchNegotiations, fetchTransactions]);

  // Synchronize official admin/payout profile to ensure 100% data parity across pages
  useEffect(() => {
    async function syncAdminData() {
      try {
        const storedUser = typeof window !== "undefined" ? localStorage.getItem("mercatox_user") : null;
        const user = storedUser ? JSON.parse(storedUser) : null;
        const currentUserId = user?.id || user?.userId || profile?.id;

        const url = currentUserId
          ? `/api/admin/sellers-suppliers?userId=${encodeURIComponent(currentUserId)}`
          : "/api/admin/sellers-suppliers";
        const res = await fetch(url);
        if (res.ok) {
          const json = await res.json();
          if (json.success && json.merchant) {
            setAdminMerchantProfile(json.merchant);
          } else if (json.success && Array.isArray(json.data) && json.data.length > 0) {
            const match =
              json.data.find(
                (m: any) =>
                  m.id === currentUserId ||
                  m.userId === currentUserId ||
                  (user?.email && m.email?.toLowerCase() === user.email.toLowerCase()) ||
                  (user?.shopName && m.shopName?.toLowerCase() === user.shopName.toLowerCase()) ||
                  (user?.name &&
                    (m.fullName?.toLowerCase() === user.name.toLowerCase() ||
                      m.shopName?.toLowerCase() === user.name.toLowerCase()))
              ) || json.data[0];
            if (match) setAdminMerchantProfile(match);
          }
        }
      } catch (err) {
        console.warn("[SupplierDashboardView] Sync admin profile error:", err);
      }
    }
    syncAdminData();
  }, [profile?.id]);

  const [timeframe, setTimeframe] = useState<"7D" | "30D" | "12M" | "All">("30D");

  // Real Financial & Operational Figures calculated purely from live backend state
  const totalRevenue = useMemo(() => {
    if (adminMerchantProfile && typeof adminMerchantProfile.grossSales === "number" && adminMerchantProfile.grossSales > 0) {
      return adminMerchantProfile.grossSales;
    }
    const orderSum = orders
      .filter((o) => o.orderStatus === "delivered" || o.paymentStatus === "released")
      .reduce((sum, o) => sum + (Number(o.total) || 0), 0);
    const txSum = transactions
      .filter((t) => (t.status as string) === "completed" || (t.status as string) === "cleared")
      .reduce((sum, t) => sum + (Number(t.amount) || 0), 0);
    return Math.max(orderSum, txSum);
  }, [orders, transactions, adminMerchantProfile]);

  const availableBalance = useMemo(() => {
    if (adminMerchantProfile && typeof adminMerchantProfile.availableBalance === "number") {
      return adminMerchantProfile.availableBalance;
    }
    const commission = Math.round(totalRevenue * 0.035 * 100) / 100;
    const paidOut = adminMerchantProfile?.totalPaidOut ?? 0;
    return Math.max(0, Math.round((totalRevenue - commission - paidOut) * 100) / 100);
  }, [adminMerchantProfile, totalRevenue]);

  const pendingPayments = useMemo(() => {
    const txPending = transactions
      .filter((tx) => tx.status === "escrow_held" || tx.status === "pending")
      .reduce((acc, tx) => acc + (Number(tx.amount) || 0), 0);
    const orderPending = orders
      .filter(
        (o) =>
          o.paymentStatus === "escrow_secured" ||
          o.orderStatus === "processing" ||
          o.orderStatus === "confirmed"
      )
      .reduce((sum, o) => sum + (Number(o.total) || 0), 0);
    return Math.max(txPending, orderPending);
  }, [transactions, orders]);

  const pendingOrders = useMemo(
    () => orders.filter((o) => o.orderStatus === "pending" || o.orderStatus === "processing").length,
    [orders]
  );
  const pendingRFQs = useMemo(
    () => rfqs.filter((r) => r.status === "new" || r.status === "negotiating").length,
    [rfqs]
  );
  const activeQuotes = useMemo(
    () => quotations.filter((q) => q.status === "sent" || q.status === "negotiating").length,
    [quotations]
  );

  const avgOrderValue = useMemo(() => {
    return orders.length > 0
      ? Math.round(orders.reduce((sum, o) => sum + (Number(o.total) || 0), 0) / orders.length)
      : totalRevenue > 0
      ? Math.round(totalRevenue / Math.max(1, orders.length))
      : 0;
  }, [orders, totalRevenue]);

  const settlementRate = useMemo(() => {
    if (orders.length === 0) return "100.0%";
    const settled = orders.filter((o) => o.paymentStatus === "released").length;
    return `${((settled / orders.length) * 100).toFixed(1)}%`;
  }, [orders]);

  const fulfillmentSla = useMemo(() => {
    if (orders.length === 0) return "100.0%";
    const fulfilled = orders.filter((o) => o.orderStatus === "delivered" || o.orderStatus === "shipped").length;
    return `${((fulfilled / orders.length) * 100).toFixed(1)}%`;
  }, [orders]);

  // Order Pipeline Distribution directly from live orders
  const pipeline = useMemo(() => {
    const totalCount = orders.length || 1;
    const newCount = orders.filter((o) => o.orderStatus === "pending" || o.orderStatus === "confirmed").length;
    const procCount = orders.filter((o) => o.orderStatus === "processing").length;
    const packedCount = orders.filter((o) => o.orderStatus === "packed").length;
    const shippedCount = orders.filter((o) => o.orderStatus === "shipped" || o.deliveryStatus === "in_transit").length;
    const deliveredCount = orders.filter((o) => o.orderStatus === "delivered").length;

    return [
      { label: tr("stageNewConfirmed"), count: newCount, percent: orders.length > 0 ? Math.round((newCount / totalCount) * 100) : 0, color: "bg-amber-400" },
      { label: tr("stageProcessingQc"), count: procCount, percent: orders.length > 0 ? Math.round((procCount / totalCount) * 100) : 0, color: "bg-blue-400" },
      { label: tr("stagePackedReady"), count: packedCount, percent: orders.length > 0 ? Math.round((packedCount / totalCount) * 100) : 0, color: "bg-indigo-400" },
      { label: tr("stageShippedTransit"), count: shippedCount, percent: orders.length > 0 ? Math.round((shippedCount / totalCount) * 100) : 0, color: "bg-cyan-400" },
      { label: tr("stageDeliveredSettled"), count: deliveredCount, percent: orders.length > 0 ? Math.round((deliveredCount / totalCount) * 100) : 0, color: "bg-emerald-400" },
    ];
  }, [orders, language]);

  // Dynamic Chart Datasets based on exact calendar dates of live orders
  const chartDatasets = useMemo(() => {
    const now = new Date();

    // 1. 7D: Last 7 consecutive calendar days (ending today)
    const d7: Array<{ label: string; fullDate: string; dateKey: string; value: number; orders: number }> = [];
    for (let i = 6; i >= 0; i--) {
      const d = new Date(now.getTime() - i * 24 * 60 * 60 * 1000);
      const dayName = d.toLocaleDateString("en-US", { weekday: "short" });
      const dayNum = d.getDate();
      const monthShort = d.toLocaleDateString("en-US", { month: "short" });
      const key = d.toISOString().split("T")[0];
      d7.push({
        label: `${dayName} ${dayNum}`,
        fullDate: `${dayName}, ${monthShort} ${dayNum}, ${d.getFullYear()}`,
        dateKey: key,
        value: 0,
        orders: 0,
      });
    }

    // 2. 30D: 6 five-day intervals covering the past 30 days
    const d30: Array<{ label: string; fullDate: string; startMs: number; endMs: number; value: number; orders: number }> = [];
    for (let i = 5; i >= 0; i--) {
      const startD = new Date(now.getTime() - (i * 5 + 4) * 24 * 60 * 60 * 1000);
      const endD = new Date(now.getTime() - i * 5 * 24 * 60 * 60 * 1000);
      const startMonth = startD.toLocaleDateString("en-US", { month: "short" });
      const endMonth = endD.toLocaleDateString("en-US", { month: "short" });
      const label =
        startMonth === endMonth
          ? `${startMonth} ${startD.getDate()}-${endD.getDate()}`
          : `${startMonth} ${startD.getDate()} - ${endMonth} ${endD.getDate()}`;
      d30.push({
        label,
        fullDate: `${startD.toLocaleDateString("en-US", { month: "short", day: "numeric" })} to ${endD.toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" })}`,
        startMs: new Date(startD).setHours(0, 0, 0, 0),
        endMs: new Date(endD).setHours(23, 59, 59, 999),
        value: 0,
        orders: 0,
      });
    }

    // 3. 12M: Last 12 consecutive calendar months
    const d12: Array<{ label: string; fullDate: string; yearMonth: string; value: number; orders: number }> = [];
    for (let i = 11; i >= 0; i--) {
      const d = new Date(now.getFullYear(), now.getMonth() - i, 1);
      const monthShort = d.toLocaleDateString("en-US", { month: "short" });
      const yearShort = d.getFullYear().toString().slice(-2);
      const ym = `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}`;
      d12.push({
        label: `${monthShort} '${yearShort}`,
        fullDate: `${d.toLocaleDateString("en-US", { month: "long", year: "numeric" })}`,
        yearMonth: ym,
        value: 0,
        orders: 0,
      });
    }

    // 4. All: Past 3 calendar years
    const currentYear = now.getFullYear();
    const dAll: Array<{ label: string; fullDate: string; year: number; value: number; orders: number }> = [
      { label: String(currentYear - 2), fullDate: `Year ${currentYear - 2}`, year: currentYear - 2, value: 0, orders: 0 },
      { label: String(currentYear - 1), fullDate: `Year ${currentYear - 1}`, year: currentYear - 1, value: 0, orders: 0 },
      { label: String(currentYear), fullDate: `Year ${currentYear} (Current)`, year: currentYear, value: 0, orders: 0 },
    ];

    // Populate from real orders and completed transactions
    const dataEvents: Array<{ amt: number; dateObj: Date }> = [];
    orders.forEach((o) => {
      dataEvents.push({
        amt: Number(o.total) || 0,
        dateObj: o.orderDate ? new Date(o.orderDate) : new Date(),
      });
    });
    if (orders.length === 0 && transactions.length > 0) {
      transactions.forEach((tx) => {
        if ((tx as any).type !== "payout" && tx.status !== "failed" && tx.status !== "refunded") {
          dataEvents.push({
            amt: Number(tx.amount) || 0,
            dateObj: tx.createdAt ? new Date(tx.createdAt) : new Date(),
          });
        }
      });
    }

    dataEvents.forEach(({ amt, dateObj }) => {
      const orderDateStr = dateObj.toISOString().split("T")[0];
      const orderMs = dateObj.getTime();
      const orderYm = `${dateObj.getFullYear()}-${String(dateObj.getMonth() + 1).padStart(2, "0")}`;
      const orderYear = dateObj.getFullYear();

      // 7D match
      const bucket7 = d7.find((b) => b.dateKey === orderDateStr);
      if (bucket7) {
        bucket7.value += amt;
        bucket7.orders += 1;
      }

      // 30D match
      const bucket30 = d30.find((b) => orderMs >= b.startMs && orderMs <= b.endMs);
      if (bucket30) {
        bucket30.value += amt;
        bucket30.orders += 1;
      }

      // 12M match
      const bucket12 = d12.find((b) => b.yearMonth === orderYm);
      if (bucket12) {
        bucket12.value += amt;
        bucket12.orders += 1;
      }

      // All match
      const bucketAll = dAll.find((b) => b.year === orderYear);
      if (bucketAll) {
        bucketAll.value += amt;
        bucketAll.orders += 1;
      } else if (dAll.length > 0) {
        dAll[dAll.length - 1].value += amt;
        dAll[dAll.length - 1].orders += 1;
      }
    });

    return { "7D": d7, "30D": d30, "12M": d12, All: dAll };
  }, [orders, transactions]);

  const chartData = chartDatasets[timeframe];
  const maxVal = Math.max(...chartData.map((d) => d.value), 1);

  // Dynamic Recent Activity Events
  const recentEvents = useMemo(() => {
    const list: Array<{
      id: string;
      type: "order" | "rfq" | "quote";
      title: string;
      subtitle: string;
      time: string;
      tab: any;
    }> = [];

    orders.slice(0, 3).forEach((o) => {
      list.push({
        id: `ord-${o.id}`,
        type: "order",
        title: tr("orderSecuredEvent", { num: o.orderNumber || o.id.slice(0, 8) }),
        subtitle: `${o.buyerCompany || "Buyer"}: ETB ${(o.total || 0).toLocaleString()}`,
        time: o.orderDate || tr("recently"),
        tab: "orders",
      });
    });

    rfqs.slice(0, 3).forEach((r) => {
      list.push({
        id: `rfq-${r.id}`,
        type: "rfq",
        title: tr("rfqInquiryEvent"),
        subtitle: `${r.buyerCompany}: ${r.requestedQty?.toLocaleString() || ""} ${r.unit || ""} ${r.productName || ""}`,
        time: r.createdAt || tr("recently"),
        tab: "rfqs",
      });
    });

    quotations.slice(0, 2).forEach((q) => {
      list.push({
        id: `quote-${q.id}`,
        type: "quote",
        title: tr("quoteIssuedEvent", { num: q.quoteNumber }),
        subtitle: `${q.buyerCompany}: ETB ${(q.total || 0).toLocaleString()}`,
        time: q.createdAt || tr("recently"),
        tab: "quotations",
      });
    });

    return list.slice(0, 4);
  }, [orders, rfqs, quotations, language]);

  return (
    <div className="space-y-6">
      {/* 1. Page Header */}
      <PageHeader
        title={tr("dashboardTitle")}
        subtitle={tr("welcomeBack", { businessName: profile.businessName })}
        breadcrumbs={[{ label: tr("breadcrumbMercatoX") }, { label: tr("breadcrumbOverview") }]}
        actions={
          <div className="flex flex-wrap items-center gap-2">
            <button
              onClick={() => {
                setActiveTab("products");
                setSubView("create-product");
              }}
              className="inline-flex items-center gap-1.5 rounded-lg bg-indigo-600 px-3.5 py-2 text-xs font-medium text-white hover:bg-indigo-500 transition-colors shadow-xs cursor-pointer"
            >
              <Plus className="h-4 w-4" />
              <span>{tr("addProductBtn")}</span>
            </button>

            <button
              onClick={() => openModal("create-quotation")}
              className="inline-flex items-center gap-1.5 rounded-lg border border-white/10 bg-white/[0.03] px-3.5 py-2 text-xs font-medium text-zinc-300 hover:bg-white/[0.08] hover:text-white transition-colors cursor-pointer"
            >
              <FileText className="h-4 w-4 text-zinc-400" />
              <span>{tr("createQuoteBtn")}</span>
            </button>

            <button
              onClick={() => setActiveTab("rfqs")}
              className="inline-flex items-center gap-1.5 rounded-lg border border-white/10 bg-white/[0.03] px-3.5 py-2 text-xs font-medium text-zinc-300 hover:bg-white/[0.08] hover:text-white transition-colors cursor-pointer"
            >
              <FileQuestion className="h-4 w-4 text-emerald-400" />
              <span>{tr("reviewRfqsBtn", { count: pendingRFQs })}</span>
            </button>
          </div>
        }
      />

      {/* 2. Linear-Style Minimal Stat Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3 sm:gap-4">
        {/* Metric 1: Revenue */}
        <div
          onClick={() => setActiveTab("analytics")}
          className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-3.5 sm:p-4 transition-all hover:border-white/20 cursor-pointer shadow-xs"
        >
          <div className="flex items-center justify-between text-zinc-400 text-xs font-medium">
            <span>{tr("statTotalRevenue")}</span>
            <TrendingUp className="h-4 w-4 text-emerald-400 shrink-0" />
          </div>
          <div className="mt-2 text-sm sm:text-base lg:text-lg font-bold font-mono tracking-tight text-white break-words">
            ETB {totalRevenue > 0 ? totalRevenue.toLocaleString(undefined, { minimumFractionDigits: 2, maximumFractionDigits: 2 }) : "0.00"}
          </div>
          <div className="mt-2 flex items-center gap-1.5 text-[11px] text-zinc-400">
            <span>{tr("statRevenueSub")}</span>
          </div>
        </div>

        {/* Metric 2: Available Escrow */}
        <div
          onClick={() => setActiveTab("payments")}
          className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-3.5 sm:p-4 transition-all hover:border-white/20 cursor-pointer shadow-xs"
        >
          <div className="flex items-center justify-between text-zinc-400 text-xs font-medium">
            <span>{tr("statAvailableBalance")}</span>
            <Wallet className="h-4 w-4 text-indigo-400 shrink-0" />
          </div>
          <div className="mt-2 text-sm sm:text-base lg:text-lg font-bold font-mono tracking-tight text-white break-words">
            ETB {availableBalance > 0 ? availableBalance.toLocaleString(undefined, { minimumFractionDigits: 2, maximumFractionDigits: 2 }) : "0.00"}
          </div>
          <div className="mt-2 flex items-center gap-1 text-[11px] text-emerald-400 font-medium">
            <span className="h-1.5 w-1.5 rounded-full bg-emerald-400 shrink-0" />
            <span>{tr("statReadyPayout")}</span>
          </div>
        </div>

        {/* Metric 3: Held in Escrow */}
        <div
          onClick={() => setActiveTab("payments")}
          className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-3.5 sm:p-4 transition-all hover:border-white/20 cursor-pointer shadow-xs"
        >
          <div className="flex items-center justify-between text-zinc-400 text-xs font-medium">
            <span>{tr("statInEscrow")}</span>
            <Clock className="h-4 w-4 text-amber-400 shrink-0" />
          </div>
          <div className="mt-2 text-sm sm:text-base lg:text-lg font-bold font-mono tracking-tight text-white break-words">
            ETB {pendingPayments > 0 ? pendingPayments.toLocaleString(undefined, { minimumFractionDigits: 2, maximumFractionDigits: 2 }) : "0.00"}
          </div>
          <div className="mt-2 text-[11px] text-zinc-400">
            <span>
              {tr("statOrdersSecured", {
                count: orders.filter((o) => o.paymentStatus === "escrow_secured").length,
              })}
            </span>
          </div>
        </div>

        {/* Metric 4: Pending Orders */}
        <div
          onClick={() => setActiveTab("orders")}
          className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-3.5 sm:p-4 transition-all hover:border-white/20 cursor-pointer shadow-xs"
        >
          <div className="flex items-center justify-between text-zinc-400 text-xs font-medium">
            <span>{tr("statPendingOrders")}</span>
            <ShoppingCart className="h-4 w-4 text-blue-400 shrink-0" />
          </div>
          <div className="mt-2 text-sm sm:text-base lg:text-lg font-bold font-mono tracking-tight text-white">
            {pendingOrders}
          </div>
          <div className="mt-2 flex items-center gap-1 text-[11px] text-blue-400">
            <span>{tr("statRequireDispatch", { count: pendingOrders })}</span>
          </div>
        </div>

        {/* Metric 5: Active RFQs */}
        <div
          onClick={() => setActiveTab("rfqs")}
          className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-3.5 sm:p-4 transition-all hover:border-white/20 cursor-pointer shadow-xs col-span-1 sm:col-span-2 lg:col-span-1"
        >
          <div className="flex items-center justify-between text-zinc-400 text-xs font-medium">
            <span>{tr("statBuyerRfqs")}</span>
            <FileQuestion className="h-4 w-4 text-purple-400 shrink-0" />
          </div>
          <div className="mt-2 text-sm sm:text-base lg:text-lg font-bold font-mono tracking-tight text-white">
            {pendingRFQs}
          </div>
          <div className="mt-2 text-[11px] text-zinc-400">
            <span>{tr("statAwaitingQuotes")}</span>
          </div>
        </div>
      </div>

      {/* 3. Middle Section: Revenue Chart & Order Pipeline */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-5 sm:gap-6">
        {/* Revenue Chart */}
        <div className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-4 sm:p-5 lg:col-span-2 space-y-4">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 border-b border-white/[0.06] pb-3">
            <div>
              <h3 className="text-sm font-semibold text-white">{tr("wholesaleTradeVolume")}</h3>
              <p className="text-xs text-zinc-400 mt-0.5">{tr("tradeVolumeSub")}</p>
            </div>

            {/* Linear-style clean timeframe toggle */}
            <div className="flex flex-wrap items-center rounded-lg border border-white/10 bg-white/[0.02] p-0.5 text-xs">
              {(["7D", "30D", "12M", "All"] as const).map((tf) => {
                const tfLabel =
                  tf === "7D"
                    ? tr("timeframe7D")
                    : tf === "30D"
                    ? tr("timeframe30D")
                    : tf === "12M"
                    ? tr("timeframe12M")
                    : tr("timeframeAll");
                return (
                  <button
                    key={tf}
                    onClick={() => setTimeframe(tf)}
                    className={`rounded-md px-2.5 py-1 font-medium transition-colors cursor-pointer ${
                      timeframe === tf
                        ? "bg-white/10 text-white font-semibold"
                        : "text-zinc-400 hover:text-white"
                    }`}
                  >
                    {tfLabel}
                  </button>
                );
              })}
            </div>
          </div>

          {/* Minimalist Bar Chart with horizontal mobile scroll */}
          <div className="pt-2 overflow-x-auto pb-2 -mx-1 px-1 scrollbar-thin scrollbar-thumb-white/10">
            <div className="min-w-[340px] sm:min-w-0">
              <div className="flex items-end justify-between gap-2 sm:gap-3 h-48 sm:h-52 px-1">
                {chartData.map((item, idx) => {
                  const heightPercent =
                    item.value > 0 && maxVal > 0 ? Math.max(12, Math.round((item.value / maxVal) * 100)) : 6;
                  return (
                    <div key={idx} className="flex-1 flex flex-col items-center gap-2 group h-full justify-end relative">
                      {/* Rich Interactive Hover Tag */}
                      <div className="opacity-0 group-hover:opacity-100 transition-all duration-150 absolute -top-14 z-20 rounded-xl bg-zinc-950/95 border border-indigo-500/30 px-3 py-1.5 text-center pointer-events-none whitespace-nowrap shadow-xl backdrop-blur-md">
                        <p className="text-[10px] font-bold text-zinc-300">{(item as any).fullDate || item.label}</p>
                        <p className="text-xs font-mono font-bold text-indigo-400">
                          ETB {item.value.toLocaleString()}
                        </p>
                        <p className="text-[9px] text-zinc-400">
                          {item.orders} {tr("ordersCountUnit")}
                        </p>
                      </div>

                      <div className="w-full max-w-[36px] bg-white/[0.03] rounded-t-md overflow-hidden flex flex-col justify-end h-full">
                        <div
                          style={{ height: `${heightPercent}%` }}
                          className={`w-full rounded-t-md transition-all duration-300 ${
                            item.value > 0
                              ? "bg-gradient-to-t from-indigo-600 to-indigo-400 group-hover:from-indigo-500 group-hover:to-indigo-300 shadow-sm"
                              : "bg-white/[0.05]"
                          }`}
                        />
                      </div>

                      <span className="text-[11px] font-medium text-zinc-400 text-center truncate w-full">
                        {item.label}
                      </span>
                    </div>
                  );
                })}
              </div>
            </div>
          </div>

          {/* Footer Sub-metrics */}
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-2.5 pt-3 border-t border-white/[0.06] text-xs">
            <div>
              <span className="text-zinc-400 block">{tr("avgOrderValue")}</span>
              <span className="font-mono font-semibold text-white mt-0.5 block">
                ETB {avgOrderValue.toLocaleString(undefined, { minimumFractionDigits: 2, maximumFractionDigits: 2 })}
              </span>
            </div>
            <div>
              <span className="text-zinc-400 block">{tr("settlementRate")}</span>
              <span className="font-mono font-semibold text-emerald-400 mt-0.5 block">
                {settlementRate}
              </span>
            </div>
            <div>
              <span className="text-zinc-400 block">{tr("fulfillmentSla")}</span>
              <span className="font-mono font-semibold text-white mt-0.5 block">
                {fulfillmentSla}
              </span>
            </div>
          </div>
        </div>

        {/* Order Fulfillment Pipeline */}
        <div className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-5 space-y-4">
          <div className="flex items-center justify-between border-b border-white/[0.06] pb-3">
            <div>
              <h3 className="text-sm font-semibold text-white">{tr("orderPipelineTitle")}</h3>
              <p className="text-xs text-zinc-400 mt-0.5">{tr("orderPipelineSub")}</p>
            </div>
            <button
              onClick={() => setActiveTab("orders")}
              className="text-xs text-indigo-400 hover:text-indigo-300 font-medium cursor-pointer"
            >
              {tr("viewOrdersLink")}
            </button>
          </div>

          <div className="space-y-3 pt-1">
            {pipeline.map((p, idx) => (
              <div key={idx} className="space-y-1.5">
                <div className="flex items-center justify-between text-xs">
                  <span className="text-zinc-300">{p.label}</span>
                  <span className="font-mono font-semibold text-white">{p.count}</span>
                </div>
                <div className="h-1.5 w-full rounded-full bg-white/[0.06] overflow-hidden">
                  <div
                    style={{ width: `${p.percent}%` }}
                    className={`h-full rounded-full ${p.color}`}
                  />
                </div>
              </div>
            ))}
          </div>

          <div className="pt-2 border-t border-white/[0.06]">
            <div className="flex items-center justify-between text-xs text-zinc-400">
              <span className="flex items-center gap-1.5">
                <ShieldCheck className="h-3.5 w-3.5 text-emerald-400" />
                <span>{tr("cbeEscrowProtection")}</span>
              </span>
              <span className="text-zinc-300 font-medium">{tr("secured100")}</span>
            </div>
          </div>
        </div>
      </div>

      {/* 4. Bottom Section: Top Products & Recent Activity */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-5 sm:gap-6">
        {/* Top Wholesale Products */}
        <div className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-5 lg:col-span-2 space-y-4">
          <div className="flex items-center justify-between border-b border-white/[0.06] pb-3">
            <div>
              <h3 className="text-sm font-semibold text-white">{tr("topItemsTitle")}</h3>
              <p className="text-xs text-zinc-400 mt-0.5">{tr("topItemsSub")}</p>
            </div>
            <button
              onClick={() => setActiveTab("products")}
              className="text-xs text-indigo-400 hover:text-indigo-300 font-medium cursor-pointer"
            >
              {tr("allProductsBtn", { count: products.length })}
            </button>
          </div>

          {/* Clean Desktop Table with smooth mobile horizontal scroll */}
          <div className="overflow-x-auto pb-2 -mx-1 px-1 scrollbar-thin scrollbar-thumb-white/10">
            <table className="w-full text-left text-xs min-w-[500px]">
              <thead>
                <tr className="border-b border-white/[0.06] text-zinc-400 font-medium uppercase text-[10px] tracking-wider">
                  <th className="pb-2.5">{tr("colProduct")}</th>
                  <th className="pb-2.5">{tr("colStock")}</th>
                  <th className="pb-2.5">{tr("colWholesaleBase")}</th>
                  <th className="pb-2.5">{tr("colSold")}</th>
                  <th className="pb-2.5">{tr("colRating")}</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-white/[0.04]">
                {products.length === 0 ? (
                  <tr>
                    <td colSpan={5} className="py-8 text-center text-xs text-zinc-500">
                      {tr("noProductsInCatalog")}
                    </td>
                  </tr>
                ) : (
                  products.slice(0, 5).map((prod) => (
                    <tr key={prod.id} className="hover:bg-white/[0.02] transition-colors">
                      <td className="py-2.5 pr-3">
                        <div className="flex items-center gap-2.5">
                          {prod.images && prod.images.length > 0 ? (
                            <img
                              src={prod.images[0]}
                              alt={prod.name}
                              className="h-9 w-9 rounded-lg object-cover border border-white/10 shrink-0"
                            />
                          ) : (
                            <div className="h-9 w-9 rounded-lg bg-zinc-800 border border-white/10 flex items-center justify-center text-zinc-400 shrink-0">
                              <Package className="h-4 w-4" />
                            </div>
                          )}
                          <div className="truncate">
                            <p className="font-medium text-white truncate max-w-[220px]">{prod.name}</p>
                            <p className="text-[11px] text-zinc-400 font-mono">{prod.sku} • {prod.category}</p>
                          </div>
                        </div>
                      </td>

                      <td className="py-2.5 font-mono text-zinc-200">
                        {prod.stock.toLocaleString()} {prod.unit}
                      </td>

                      <td className="py-2.5 font-mono font-semibold text-emerald-400">
                        ETB {prod.basePrice.toLocaleString()} / {prod.unit}
                      </td>

                      <td className="py-2.5 font-mono text-zinc-300">
                        {prod.salesCount.toLocaleString()} {prod.unit}
                      </td>

                      <td className="py-2.5">
                        <div className="flex items-center gap-1 text-zinc-300 font-medium">
                          <Star className="h-3 w-3 fill-amber-400 text-amber-400" />
                          <span>{prod.rating || "5.0"}</span>
                        </div>
                      </td>
                    </tr>
                  ))
                )}
              </tbody>
            </table>
          </div>
        </div>

        {/* Recent Activity Feed */}
        <div className="rounded-xl border border-white/[0.08] bg-[#0d121c] p-5 space-y-4">
          <div className="flex items-center justify-between border-b border-white/[0.06] pb-3">
            <div>
              <h3 className="text-sm font-semibold text-white">{tr("recentActivityTitle")}</h3>
              <p className="text-xs text-zinc-400 mt-0.5">{tr("recentActivitySub")}</p>
            </div>
          </div>

          <div className="space-y-3.5 text-xs">
            {recentEvents.length === 0 ? (
              <div className="py-8 text-center text-xs text-zinc-500">
                {tr("noRecentActivity")}
              </div>
            ) : (
              recentEvents.map((evt) => (
                <div
                  key={evt.id}
                  onClick={() => setActiveTab(evt.tab)}
                  className="flex items-start gap-3 cursor-pointer group"
                >
                  <div className="mt-0.5 flex h-6 w-6 shrink-0 items-center justify-center rounded-md bg-indigo-500/10 text-indigo-400">
                    {evt.type === "order" ? (
                      <ShoppingCart className="h-3.5 w-3.5" />
                    ) : evt.type === "rfq" ? (
                      <FileQuestion className="h-3.5 w-3.5" />
                    ) : (
                      <FileText className="h-3.5 w-3.5" />
                    )}
                  </div>
                  <div className="min-w-0">
                    <p className="font-medium text-white group-hover:text-indigo-300 transition-colors">
                      {evt.title}
                    </p>
                    <p className="text-zinc-400 text-[11px] truncate">{evt.subtitle}</p>
                    <span className="text-[10px] text-zinc-500 font-mono">{evt.time}</span>
                  </div>
                </div>
              ))
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
