"use client";

import React, { useState } from "react";
import { PieChart as PieIcon, ShieldCheck } from "lucide-react";
import { useTranslation } from "@/store/language-store";

export interface ProviderSlice {
  provider?: string;
  name: string;
  share: number; // percentage 0 - 100
  amount?: number; // in ETB
  totalAmount?: number;
  count?: number;
  color: string;
  glowColor: string;
}

const DEFAULT_SLICES: ProviderSlice[] = [
  {
    provider: "CHAPA",
    name: "Chapa Gateway (Cards/Awash)",
    share: 75.0,
    amount: 7433269,
    count: 73,
    color: "#10b981",
    glowColor: "rgba(16, 185, 129, 0.4)",
  },
  {
    provider: "TELEBIRR",
    name: "Telebirr SuperApp",
    share: 25.0,
    amount: 2472900,
    count: 18,
    color: "#06b6d4",
    glowColor: "rgba(6, 182, 212, 0.4)",
  },
  {
    provider: "CBE_BIRR",
    name: "CBE Birr / Bank Transfer",
    share: 0.1,
    amount: 1590,
    count: 1,
    color: "#a855f7",
    glowColor: "rgba(168, 85, 247, 0.4)",
  },
];

interface PaymentPieChartProps {
  providers?: ProviderSlice[];
  totalVolume?: number;
}

export function PaymentPieChart({
  providers,
  totalVolume: propTotalVolume,
}: PaymentPieChartProps) {
  const { t } = useTranslation();
  const [hoveredSlice, setHoveredSlice] = useState<number | null>(null);

  // Safe currency formatting helper
  const formatAmount = (num?: number | null): string => {
    const val = Number(num ?? 0);
    if (isNaN(val)) return "ETB 0";
    if (val >= 1_000_000) return `ETB ${(val / 1_000_000).toFixed(1)}M`;
    if (val >= 1_000) return `ETB ${(val / 1_000).toFixed(1)}K`;
    return `ETB ${val.toLocaleString()}`;
  };

  // Only consider active/available payment methods (count > 0 or amount > 0)
  const incoming = providers && providers.length > 0 ? providers : DEFAULT_SLICES;
  const filteredSlices = incoming
    .map((s) => ({
      ...s,
      amount: Number(s.amount ?? s.totalAmount ?? 0),
      count: Number(s.count ?? 0),
      share: Number(s.share ?? 0),
    }))
    .filter((s) => s.count > 0 || s.amount > 0);

  const rawSlices: ProviderSlice[] =
    filteredSlices.length > 0 ? filteredSlices : DEFAULT_SLICES;

  const totalCalculated = rawSlices.reduce(
    (acc, s) => acc + (Number(s.amount) || 0),
    0
  );
  const totalVolume = Number(propTotalVolume ?? totalCalculated ?? 0);

  // Re-normalize share so available active methods total 100%
  const activeSlices: ProviderSlice[] = rawSlices.map((s) => {
    let computedShare = s.share;
    if (totalCalculated > 0) {
      computedShare = Number(((s.amount! / totalCalculated) * 100).toFixed(1));
    }
    return {
      ...s,
      share: computedShare,
    };
  });

  const radius = 64;
  const innerRadius = 44;
  const cx = 80;
  const cy = 80;

  let cumulativeAngle = -90; // start at top

  const nonZeroSlices = activeSlices.filter((s) => (s.share || 0) > 0);

  const paths = activeSlices.map((slice, index) => {
    const isHovered = hoveredSlice === index;
    const currentRadius = isHovered ? radius + 4 : radius;
    const shareVal = Number(slice.share || 0);

    if (shareVal >= 99.9 || (nonZeroSlices.length === 1 && shareVal > 0)) {
      const d = `
        M ${cx} ${cy - currentRadius}
        A ${currentRadius} ${currentRadius} 0 1 1 ${cx} ${cy + currentRadius}
        A ${currentRadius} ${currentRadius} 0 1 1 ${cx} ${cy - currentRadius}
        M ${cx} ${cy - innerRadius}
        A ${innerRadius} ${innerRadius} 0 1 0 ${cx} ${cy + innerRadius}
        A ${innerRadius} ${innerRadius} 0 1 0 ${cx} ${cy - innerRadius}
        Z
      `;
      return { ...slice, d, isHovered, index, angle: 360 };
    }

    if (shareVal <= 0) {
      return { ...slice, d: "", isHovered, index, angle: 0 };
    }

    const angle = (shareVal / 100) * 360;
    const startAngle = cumulativeAngle;
    const endAngle = cumulativeAngle + angle;
    cumulativeAngle += angle;

    const startRad = (startAngle * Math.PI) / 180;
    const endRad = (endAngle * Math.PI) / 180;

    const x1 = cx + currentRadius * Math.cos(startRad);
    const y1 = cy + currentRadius * Math.sin(startRad);
    const x2 = cx + currentRadius * Math.cos(endRad);
    const y2 = cy + currentRadius * Math.sin(endRad);

    const x3 = cx + innerRadius * Math.cos(endRad);
    const y3 = cy + innerRadius * Math.sin(endRad);
    const x4 = cx + innerRadius * Math.cos(startRad);
    const y4 = cy + innerRadius * Math.sin(startRad);

    const largeArc = angle > 180 ? 1 : 0;

    const d = `
      M ${x1} ${y1}
      A ${currentRadius} ${currentRadius} 0 ${largeArc} 1 ${x2} ${y2}
      L ${x3} ${y3}
      A ${innerRadius} ${innerRadius} 0 ${largeArc} 0 ${x4} ${y4}
      Z
    `;

    return { ...slice, d, isHovered, index, angle };
  });

  const activeSlice = hoveredSlice !== null ? activeSlices[hoveredSlice] : null;

  return (
    <div className="w-full overflow-hidden rounded-xl border border-white/10 bg-[#0d121f]/90 p-3 sm:p-4 shadow-xl backdrop-blur-xl">
      {/* Header */}
      <div className="flex items-center justify-between pb-2.5 border-b border-white/10">
        <div className="flex items-center gap-2 min-w-0">
          <PieIcon className="h-3.5 w-3.5 text-cyan-400 shrink-0" />
          <h3 className="text-xs font-semibold text-white truncate">
            {t("admin.overview.paymentProviders", "Payment Provider Share")}
          </h3>
        </div>
        <span className="text-[10px] font-mono font-medium text-cyan-400 shrink-0 ml-2">
          {formatAmount(totalVolume)} {t("admin.overview.total", "Total")}
        </span>
      </div>

      <div className="mt-3 flex flex-col items-center gap-3.5 w-full">
        {/* SVG Donut Chart */}
        <div className="relative shrink-0 flex items-center justify-center my-0.5">
          <svg
            width="160"
            height="160"
            viewBox="0 0 160 160"
            className="overflow-visible"
          >
            {paths
              .filter((p) => Boolean(p.d))
              .map((p) => (
                <path
                  key={p.index}
                  d={p.d}
                  fill={p.color}
                  stroke="#0d121f"
                  strokeWidth="2.5"
                  className="transition-all duration-200 cursor-pointer"
                  style={{
                    filter: p.isHovered
                      ? `drop-shadow(0 0 8px ${p.glowColor})`
                      : undefined,
                    opacity: hoveredSlice === null || p.isHovered ? 1 : 0.65,
                  }}
                  onMouseEnter={() => setHoveredSlice(p.index)}
                  onMouseLeave={() => setHoveredSlice(null)}
                />
              ))}
          </svg>

          {/* Center Info Text */}
          <div className="pointer-events-none absolute inset-0 flex flex-col items-center justify-center text-center">
            {activeSlice ? (
              <>
                <span className="text-base font-bold font-mono text-white leading-none">
                  {activeSlice.share ?? 0}%
                </span>
                <span className="text-[9px] font-medium text-zinc-300 max-w-[85px] truncate mt-1">
                  {activeSlice.name.split(" ")[0]}
                </span>
                <span className="text-[8.5px] font-mono text-cyan-400 mt-0.5">
                  {activeSlice.count !== undefined
                    ? `${activeSlice.count} txns`
                    : formatAmount(activeSlice.amount)}
                </span>
              </>
            ) : (
              <>
                <span className="text-[9px] font-mono tracking-wider text-zinc-400 leading-none">
                  VOLUME
                </span>
                <span className="text-sm font-bold font-mono text-white mt-0.5 leading-tight">
                  {formatAmount(totalVolume)}
                </span>
                <div className="flex items-center gap-0.5 mt-0.5 text-[8.5px] font-mono text-emerald-400">
                  <ShieldCheck className="w-2.5 h-2.5" />
                  <span>Active Gateway</span>
                </div>
              </>
            )}
          </div>
        </div>

        {/* Legend List - Full width container with safe truncation and padding */}
        <div className="w-full space-y-1.5">
          {activeSlices.map((slice, i) => {
            const isHovered = hoveredSlice === i;
            return (
              <div
                key={slice.provider || i}
                onMouseEnter={() => setHoveredSlice(i)}
                onMouseLeave={() => setHoveredSlice(null)}
                className={`flex items-center justify-between rounded-lg p-2 transition-all cursor-pointer border ${
                  isHovered
                    ? "bg-white/[0.08] border-white/20 shadow-sm"
                    : "bg-white/[0.02] border-white/5 hover:bg-white/[0.05]"
                }`}
              >
                {/* Left: Dot & Name & Txn Count */}
                <div className="flex items-center gap-2.5 min-w-0 flex-1 mr-2">
                  <span
                    className="h-2.5 w-2.5 rounded-full shrink-0 shadow-sm"
                    style={{
                      backgroundColor: slice.color,
                      boxShadow: isHovered ? `0 0 8px ${slice.glowColor}` : undefined,
                    }}
                  />
                  <div className="min-w-0 flex-1">
                    <span className="text-[11px] sm:text-xs font-medium text-zinc-100 block truncate">
                      {slice.name}
                    </span>
                    <span className="text-[9px] sm:text-[9.5px] text-zinc-400 block truncate">
                      {slice.count !== undefined
                        ? `${slice.count} recorded transaction${slice.count !== 1 ? "s" : ""}`
                        : "Active provider"}
                    </span>
                  </div>
                </div>

                {/* Right: Share Badge & Amount */}
                <div className="text-right shrink-0 flex flex-col items-end">
                  <span className="inline-flex items-center rounded px-1.5 py-0.2 text-[10.5px] sm:text-[11px] font-bold font-mono bg-white/10 text-white">
                    {slice.share ?? 0}%
                  </span>
                  <span className="text-[10px] sm:text-[10.5px] font-mono text-cyan-300 font-semibold mt-0.5">
                    {formatAmount(slice.amount)}
                  </span>
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
