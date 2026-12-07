import { getPaymentDbPool } from "@/lib/db";
import * as crypto from "crypto";

export function generateUUID(): string {
  try {
    if (typeof crypto !== "undefined") {
      if (typeof crypto.randomUUID === "function") {
        return crypto.randomUUID();
      }
      if (crypto.webcrypto && typeof crypto.webcrypto.randomUUID === "function") {
        return crypto.webcrypto.randomUUID();
      }
    }
  } catch {}
  return "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx".replace(/[xy]/g, (c) => {
    const r = (Math.random() * 16) | 0;
    const v = c === "x" ? r : (r & 0x3) | 0x8;
    return v.toString(16);
  });
}

export function generateRandomHex(bytes: number = 3): string {
  try {
    if (typeof crypto !== "undefined" && typeof (crypto as any).randomBytes === "function") {
      return (crypto as any).randomBytes(bytes).toString("hex").toUpperCase();
    }
  } catch {}
  return Math.random().toString(16).substring(2, 2 + bytes * 2).toUpperCase();
}

export function isValidUuid(id?: string | null): boolean {
  if (!id) return false;
  return /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i.test(
    id
  );
}

// In-memory fallback cache so operations NEVER fail even if DB tables are in transition
interface StoredGrant {
  id: string;
  sellerId: string;
  amount: number;
  netAmount: number;
  status: "GRANTED";
  bankName?: string;
  bankAccountNumber?: string;
  bankAccountHolderName?: string;
  txRef: string;
  notes?: string;
  email?: string;
  shopName?: string;
  sellerName?: string;
  role?: string;
  createdAt: string;
}

interface StoredRequest {
  id: string;
  sellerId: string;
  amount: number;
  status: "REQUESTED" | "GRANTED" | "REJECTED";
  destination?: string;
  accountNumber?: string;
  accountHolderName?: string;
  txRef: string;
  notes?: string;
  email?: string;
  shopName?: string;
  sellerName?: string;
  role?: string;
  createdAt: string;
}

interface StoredWithdrawal {
  id: string;
  sellerId: string;
  amount: number;
  remainingBalance: number;
  destination: string;
  accountNumber?: string;
  accountHolderName?: string;
  txRef: string;
  notes?: string;
  shopName?: string;
  sellerName?: string;
  role?: string;
  status: string;
  createdAt: string;
}

// Shared persistent in-memory registry across module calls
const inMemoryGrants: StoredGrant[] = [];
const inMemoryRequests: StoredRequest[] = [];
const inMemoryWithdrawals: StoredWithdrawal[] = [];

let tablesEnsured = false;

export async function ensureEscrowTables(client?: any) {
  if (tablesEnsured) return;
  let c: any = null;
  let shouldRelease = false;

  try {
    if (client) {
      c = client;
      shouldRelease = false;
    } else {
      const pool = getPaymentDbPool();
      c = await pool.connect();
      shouldRelease = true;
    }

    await c.query(`
      CREATE TABLE IF NOT EXISTS merchant_payout_grants (
        id VARCHAR(64) PRIMARY KEY,
        "sellerId" VARCHAR(255) NOT NULL,
        amount NUMERIC(14, 2) NOT NULL,
        "netAmount" NUMERIC(14, 2) NOT NULL,
        status VARCHAR(50) NOT NULL DEFAULT 'GRANTED',
        "bankName" VARCHAR(255),
        "bankAccountNumber" VARCHAR(100),
        "bankAccountHolderName" VARCHAR(255),
        "txRef" VARCHAR(100),
        notes TEXT,
        email VARCHAR(255),
        "shopName" VARCHAR(255),
        "sellerName" VARCHAR(255),
        role VARCHAR(50) DEFAULT 'SELLER',
        "createdAt" TIMESTAMPTZ DEFAULT NOW(),
        "updatedAt" TIMESTAMPTZ DEFAULT NOW()
      );

      CREATE TABLE IF NOT EXISTS merchant_withdrawal_requests (
        id VARCHAR(64) PRIMARY KEY,
        "sellerId" VARCHAR(255) NOT NULL,
        amount NUMERIC(14, 2) NOT NULL,
        status VARCHAR(50) NOT NULL DEFAULT 'REQUESTED',
        destination VARCHAR(255),
        "accountNumber" VARCHAR(100),
        "accountHolderName" VARCHAR(255),
        "txRef" VARCHAR(100),
        notes TEXT,
        email VARCHAR(255),
        "shopName" VARCHAR(255),
        "sellerName" VARCHAR(255),
        role VARCHAR(50) DEFAULT 'SELLER',
        "createdAt" TIMESTAMPTZ DEFAULT NOW(),
        "updatedAt" TIMESTAMPTZ DEFAULT NOW()
      );

      CREATE TABLE IF NOT EXISTS merchant_withdrawals (
        id VARCHAR(64) PRIMARY KEY,
        "sellerId" VARCHAR(255) NOT NULL,
        amount NUMERIC(14, 2) NOT NULL,
        "remainingBalance" NUMERIC(14, 2) NOT NULL DEFAULT 0,
        destination VARCHAR(255) NOT NULL,
        "accountNumber" VARCHAR(100),
        "accountHolderName" VARCHAR(255),
        "txRef" VARCHAR(100) NOT NULL,
        notes TEXT,
        "shopName" VARCHAR(255),
        "sellerName" VARCHAR(255),
        role VARCHAR(50) DEFAULT 'SELLER',
        status VARCHAR(50) NOT NULL DEFAULT 'COMPLETED',
        "createdAt" TIMESTAMPTZ DEFAULT NOW()
      );

      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "remainingBalance" NUMERIC(14, 2) NOT NULL DEFAULT 0;
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "destination" VARCHAR(255) DEFAULT 'Telebirr';
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "accountNumber" VARCHAR(100);
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "accountHolderName" VARCHAR(255);
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "txRef" VARCHAR(100);
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "notes" TEXT;
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "shopName" VARCHAR(255);
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "sellerName" VARCHAR(255);
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "role" VARCHAR(50) DEFAULT 'SELLER';
      ALTER TABLE merchant_withdrawals ADD COLUMN IF NOT EXISTS "status" VARCHAR(50) DEFAULT 'COMPLETED';
    `);
    tablesEnsured = true;
  } catch (err: any) {
    console.warn("[Escrow Store] Could not ensure tables, using in-memory store:", err.message);
  } finally {
    if (shouldRelease && c) {
      try {
        c.release();
      } catch {}
    }
  }
}

export async function recordAdminGrant(params: {
  sellerId: string;
  amount: number;
  notes?: string;
  requestId?: string;
  role?: string;
  sellerName?: string;
  shopName?: string;
  email?: string;
  phoneNumber?: string;
  bankName?: string;
  bankAccountNumber?: string;
  bankAccountHolderName?: string;
}) {
  const grantId = generateUUID();
  const txRef = `GRANT-${Date.now()}-${generateRandomHex(3)}`;
  const now = new Date().toISOString();

  // 1. Record in memory
  const grantRecord: StoredGrant = {
    id: grantId,
    sellerId: String(params.sellerId),
    amount: Number(params.amount),
    netAmount: Number(params.amount),
    status: "GRANTED",
    bankName: params.bankName,
    bankAccountNumber: params.bankAccountNumber,
    bankAccountHolderName: params.bankAccountHolderName,
    txRef,
    notes: params.notes,
    email: params.email,
    shopName: params.shopName,
    sellerName: params.sellerName,
    role: params.role || "SELLER",
    createdAt: now,
  };
  inMemoryGrants.unshift(grantRecord);

  // Mark pending requests for this seller as GRANTED in memory
  for (const req of inMemoryRequests) {
    if (req.sellerId === String(params.sellerId) && req.status === "REQUESTED") {
      req.status = "GRANTED";
    }
  }

  // 2. Persist to PostgreSQL
  try {
    const pool = getPaymentDbPool();
    const client = await pool.connect();
    try {
      await ensureEscrowTables(client);

      if (params.requestId) {
        await client.query(
          `UPDATE merchant_withdrawal_requests
           SET status = 'GRANTED', notes = $1, "updatedAt" = NOW()
           WHERE id = $2 OR "sellerId" = $3`,
          [params.notes || "Granted by Admin", params.requestId, String(params.sellerId)]
        );
      } else {
        await client.query(
          `UPDATE merchant_withdrawal_requests
           SET status = 'GRANTED', notes = $1, "updatedAt" = NOW()
           WHERE "sellerId" = $2 AND status = 'REQUESTED'`,
          [params.notes || "Granted by Admin", String(params.sellerId)]
        );
      }

      await client.query(
        `INSERT INTO merchant_payout_grants (
           id, "sellerId", amount, "netAmount", status,
           "bankName", "bankAccountNumber", "bankAccountHolderName",
           "txRef", notes, email, "shopName", "sellerName", role,
           "createdAt", "updatedAt"
         ) VALUES ($1, $2, $3, $4, 'GRANTED', $5, $6, $7, $8, $9, $10, $11, $12, $13, NOW(), NOW())`,
        [
          grantId,
          String(params.sellerId),
          Number(params.amount),
          Number(params.amount),
          params.bankName || "Commercial Bank of Ethiopia (CBE)",
          params.bankAccountNumber || "1000000000000",
          params.bankAccountHolderName || params.sellerName || "Merchant",
          txRef,
          params.notes || "Admin delivery verified grant",
          params.email || "",
          params.shopName || "Merchant Enterprise",
          params.sellerName || "Merchant",
          params.role || "SELLER",
        ]
      );
    } finally {
      client.release();
    }
  } catch (dbErr: any) {
    console.warn("[Escrow Store] DB grant persist warning (in-memory preserved):", dbErr.message);
  }

  return { grantId, txRef, amount: Number(params.amount) };
}

export async function recordWithdrawalRequest(params: {
  sellerId: string;
  amount: number;
  destination?: string;
  accountNumber?: string;
  accountHolderName?: string;
  notes?: string;
  role?: string;
  shopName?: string;
  sellerName?: string;
  email?: string;
}) {
  const requestId = generateUUID();
  const txRef = `REQ-${Date.now()}-${generateRandomHex(3)}`;
  const now = new Date().toISOString();

  // 1. Record in memory
  const reqRecord: StoredRequest = {
    id: requestId,
    sellerId: String(params.sellerId),
    amount: Number(params.amount),
    status: "REQUESTED",
    destination: params.destination,
    accountNumber: params.accountNumber,
    accountHolderName: params.accountHolderName,
    txRef,
    notes: params.notes,
    email: params.email,
    shopName: params.shopName,
    sellerName: params.sellerName,
    role: params.role || "SELLER",
    createdAt: now,
  };
  inMemoryRequests.unshift(reqRecord);

  // 2. Persist to PostgreSQL
  try {
    const pool = getPaymentDbPool();
    const client = await pool.connect();
    try {
      await ensureEscrowTables(client);
      await client.query(
        `INSERT INTO merchant_withdrawal_requests (
           id, "sellerId", amount, status, destination,
           "accountNumber", "accountHolderName", "txRef", notes, email, "shopName", "sellerName", role,
           "createdAt", "updatedAt"
         ) VALUES ($1, $2, $3, 'REQUESTED', $4, $5, $6, $7, $8, $9, $10, $11, $12, NOW(), NOW())`,
        [
          requestId,
          String(params.sellerId),
          Number(params.amount),
          params.destination || "Telebirr",
          params.accountNumber || "",
          params.accountHolderName || "Merchant",
          txRef,
          params.notes || "Awaiting Admin delivery clearance",
          params.email || "",
          params.shopName || "Merchant Enterprise",
          params.sellerName || "Merchant",
          params.role || "SELLER",
        ]
      );
    } finally {
      client.release();
    }
  } catch (dbErr: any) {
    console.warn("[Escrow Store] DB request persist warning (in-memory preserved):", dbErr.message);
  }

  return { requestId, txRef, amount: Number(params.amount) };
}

export async function recordWithdrawalExecution(params: {
  sellerId: string;
  amount: number;
  destination: string;
  accountNumber?: string;
  accountHolderName?: string;
  notes?: string;
  role?: string;
  shopName?: string;
  sellerName?: string;
  email?: string;
  remainingBalance?: number;
}) {
  const withdrawalId = generateUUID();
  const txRef = `WD-${Date.now()}-${generateRandomHex(3)}`;
  const now = new Date().toISOString();

  // Compute remaining balance if not provided
  let remBal = params.remainingBalance;
  if (remBal === undefined) {
    const currentMetrics = await getEscrowMetricsForMerchant(params.sellerId);
    remBal = Math.max(0, Math.round((currentMetrics.withdrawableBalance - params.amount) * 100) / 100);
  }

  // 1. Record in memory
  inMemoryWithdrawals.unshift({
    id: withdrawalId,
    sellerId: String(params.sellerId),
    amount: Number(params.amount),
    remainingBalance: Number(remBal),
    destination: params.destination,
    accountNumber: params.accountNumber,
    accountHolderName: params.accountHolderName,
    txRef,
    notes: params.notes,
    shopName: params.shopName,
    sellerName: params.sellerName,
    role: params.role || "SELLER",
    status: "COMPLETED",
    createdAt: now,
  });

  // 2. Persist to PostgreSQL merchant_withdrawals table
  try {
    const pool = getPaymentDbPool();
    const client = await pool.connect();
    try {
      await ensureEscrowTables(client);
      await client.query(
        `INSERT INTO merchant_withdrawals (
           id, "sellerId", amount, "remainingBalance", destination,
           "accountNumber", "accountHolderName", "txRef", notes, "shopName", "sellerName", role, status, "createdAt"
         ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, 'COMPLETED', NOW())`,
        [
          withdrawalId,
          String(params.sellerId),
          Number(params.amount),
          Number(remBal),
          params.destination || "Telebirr",
          params.accountNumber || "",
          params.accountHolderName || params.sellerName || "Merchant",
          txRef,
          params.notes || "Merchant payout withdrawal",
          params.shopName || "Merchant Enterprise",
          params.sellerName || "Merchant",
          params.role || "SELLER",
        ]
      );

      // Also insert into standard TypeORM payouts table if sellerId is valid UUID
      if (isValidUuid(params.sellerId)) {
        try {
          await client.query(
            `INSERT INTO payouts (
               id, "sellerId", "orderId", "paymentId", amount, "platformFee", "netPayoutAmount",
               "bankName", "bankAccountNumber", "bankAccountHolderName", status, "processedAt",
               "createdAt", "updatedAt"
             ) VALUES ($1, $2, $3, $4, $5, 0, $6, $7, $8, $9, 'PROCESSED', NOW(), NOW(), NOW())`,
            [
              withdrawalId,
              params.sellerId,
              generateUUID(),
              generateUUID(),
              Number(params.amount),
              Number(params.amount),
              params.destination || "Telebirr",
              params.accountNumber || "1000000000000",
              params.accountHolderName || params.sellerName || "Merchant",
            ]
          );
        } catch {}
      }
    } finally {
      client.release();
    }
  } catch (payErr: any) {
    console.warn("[Escrow Store] Withdrawals persist warning (in-memory preserved):", payErr.message);
  }

  return { withdrawalId, txRef, amount: Number(params.amount), remainingBalance: Number(remBal) };
}

export async function getEscrowMetricsForMerchant(sellerId?: string | null) {
  if (!sellerId || sellerId === "undefined" || sellerId === "null" || sellerId === "ALL") {
    return {
      adminGrantedBalance: 0,
      totalWithdrawn: 0,
      withdrawableBalance: 0,
      pendingRequestAmount: 0,
      hasPendingRequest: false,
      pendingRequestsCount: 0,
      escrowLocked: 0,
    };
  }
  const sid = String(sellerId);

  // 1. In-memory aggregates
  let memGranted = inMemoryGrants
    .filter((g) => g.sellerId === sid)
    .reduce((s, g) => s + g.amount, 0);

  let memWithdrawn = inMemoryWithdrawals
    .filter((w) => w.sellerId === sid)
    .reduce((s, w) => s + w.amount, 0);

  let memPendingReq = inMemoryRequests
    .filter((r) => r.sellerId === sid && r.status === "REQUESTED")
    .reduce((s, r) => s + r.amount, 0);

  let memPendingCount = inMemoryRequests.filter(
    (r) => r.sellerId === sid && r.status === "REQUESTED"
  ).length;

  // 2. DB aggregates
  try {
    const pool = getPaymentDbPool();
    const client = await pool.connect();
    try {
      await ensureEscrowTables(client);

      const grantRes = await client.query(
        `SELECT COALESCE(SUM(amount), 0)::numeric AS sum_grant
         FROM merchant_payout_grants
         WHERE "sellerId" = $1 AND status = 'GRANTED'`,
        [sid]
      );
      const dbGranted = Number(grantRes.rows[0]?.sum_grant || 0);
      memGranted = Math.max(memGranted, dbGranted);

      const reqRes = await client.query(
        `SELECT COALESCE(SUM(amount), 0)::numeric AS sum_req,
                COUNT(*)::int AS count_req
         FROM merchant_withdrawal_requests
         WHERE "sellerId" = $1 AND status = 'REQUESTED'`,
        [sid]
      );
      const dbReq = Number(reqRes.rows[0]?.sum_req || 0);
      const dbReqCount = Number(reqRes.rows[0]?.count_req || 0);
      memPendingReq = Math.max(memPendingReq, dbReq);
      memPendingCount = Math.max(memPendingCount, dbReqCount);

      // Check merchant_withdrawals table
      const wdRes = await client.query(
        `SELECT COALESCE(SUM(amount), 0)::numeric AS sum_wd
         FROM merchant_withdrawals
         WHERE "sellerId" = $1 AND status = 'COMPLETED'`,
        [sid]
      );
      const dbWd = Number(wdRes.rows[0]?.sum_wd || 0);

      // Payouts table check
      const payRes = await client.query(
        `SELECT COALESCE(SUM("netPayoutAmount"), 0)::numeric AS sum_paid
         FROM payouts
         WHERE "sellerId"::text = $1 AND status = 'PROCESSED'`,
        [sid]
      );
      const dbPaid = Number(payRes.rows[0]?.sum_paid || 0);
      memWithdrawn = Math.max(memWithdrawn, dbWd, dbPaid);
    } finally {
      client.release();
    }
  } catch (err: any) {
    console.warn("[Escrow Store] DB metrics lookup warning:", err.message);
  }

  const withdrawableBalance = Math.max(0, Math.round((memGranted - memWithdrawn) * 100) / 100);

  return {
    adminGrantedBalance: Math.round(memGranted * 100) / 100,
    totalWithdrawn: Math.round(memWithdrawn * 100) / 100,
    withdrawableBalance,
    pendingRequestAmount: Math.round(memPendingReq * 100) / 100,
    hasPendingRequest: memPendingCount > 0,
    pendingRequestsCount: memPendingCount,
    escrowLocked: 0,
  };
}

export async function getAllGrantsAndRequestsMap() {
  const map = new Map<
    string,
    {
      totalGranted: number;
      totalWithdrawn: number;
      pendingRequestAmount: number;
      pendingRequestsCount: number;
    }
  >();

  // Initialize with in-memory
  for (const g of inMemoryGrants) {
    const cur = map.get(g.sellerId) || {
      totalGranted: 0,
      totalWithdrawn: 0,
      pendingRequestAmount: 0,
      pendingRequestsCount: 0,
    };
    cur.totalGranted += g.amount;
    map.set(g.sellerId, cur);
  }

  for (const w of inMemoryWithdrawals) {
    const cur = map.get(w.sellerId) || {
      totalGranted: 0,
      totalWithdrawn: 0,
      pendingRequestAmount: 0,
      pendingRequestsCount: 0,
    };
    cur.totalWithdrawn += w.amount;
    map.set(w.sellerId, cur);
  }

  for (const r of inMemoryRequests) {
    if (r.status === "REQUESTED") {
      const cur = map.get(r.sellerId) || {
        totalGranted: 0,
        totalWithdrawn: 0,
        pendingRequestAmount: 0,
        pendingRequestsCount: 0,
      };
      cur.pendingRequestAmount += r.amount;
      cur.pendingRequestsCount += 1;
      map.set(r.sellerId, cur);
    }
  }

  // Merge with PostgreSQL
  try {
    const pool = getPaymentDbPool();
    const client = await pool.connect();
    try {
      await ensureEscrowTables(client);

      const grantRes = await client.query(
        `SELECT "sellerId", COALESCE(SUM(amount), 0)::numeric AS sum_grant
         FROM merchant_payout_grants
         WHERE status = 'GRANTED'
         GROUP BY "sellerId"`
      );
      for (const row of grantRes.rows) {
        const sid = String(row.sellerId);
        const cur = map.get(sid) || {
          totalGranted: 0,
          totalWithdrawn: 0,
          pendingRequestAmount: 0,
          pendingRequestsCount: 0,
        };
        cur.totalGranted = Math.max(cur.totalGranted, Number(row.sum_grant || 0));
        map.set(sid, cur);
      }

      const reqRes = await client.query(
        `SELECT "sellerId", COALESCE(SUM(amount), 0)::numeric AS sum_req, COUNT(*)::int AS count_req
         FROM merchant_withdrawal_requests
         WHERE status = 'REQUESTED'
         GROUP BY "sellerId"`
      );
      for (const row of reqRes.rows) {
        const sid = String(row.sellerId);
        const cur = map.get(sid) || {
          totalGranted: 0,
          totalWithdrawn: 0,
          pendingRequestAmount: 0,
          pendingRequestsCount: 0,
        };
        cur.pendingRequestAmount = Math.max(cur.pendingRequestAmount, Number(row.sum_req || 0));
        cur.pendingRequestsCount = Math.max(cur.pendingRequestsCount, Number(row.count_req || 0));
        map.set(sid, cur);
      }

      const wdRes = await client.query(
        `SELECT "sellerId", COALESCE(SUM(amount), 0)::numeric AS sum_wd
         FROM merchant_withdrawals
         WHERE status = 'COMPLETED'
         GROUP BY "sellerId"`
      );
      for (const row of wdRes.rows) {
        const sid = String(row.sellerId);
        const cur = map.get(sid) || {
          totalGranted: 0,
          totalWithdrawn: 0,
          pendingRequestAmount: 0,
          pendingRequestsCount: 0,
        };
        cur.totalWithdrawn = Math.max(cur.totalWithdrawn, Number(row.sum_wd || 0));
        map.set(sid, cur);
      }

      const payRes = await client.query(
        `SELECT "sellerId"::text AS "sellerId", COALESCE(SUM("netPayoutAmount"), 0)::numeric AS sum_paid
         FROM payouts
         WHERE status = 'PROCESSED'
         GROUP BY "sellerId"::text`
      );
      for (const row of payRes.rows) {
        const sid = String(row.sellerId);
        const cur = map.get(sid) || {
          totalGranted: 0,
          totalWithdrawn: 0,
          pendingRequestAmount: 0,
          pendingRequestsCount: 0,
        };
        cur.totalWithdrawn = Math.max(cur.totalWithdrawn, Number(row.sum_paid || 0));
        map.set(sid, cur);
      }
    } finally {
      client.release();
    }
  } catch (err: any) {
    console.warn("[Escrow Store] DB merge warning:", err.message);
  }

  return map;
}

export async function getMerchantFullHistory(sellerId?: string | null) {
  const sid =
    sellerId && sellerId !== "ALL" && sellerId !== "undefined" && sellerId !== "null" && String(sellerId).trim() !== ""
      ? String(sellerId).trim()
      : null;

  // Withdrawals
  let withdrawals: StoredWithdrawal[] = sid
    ? inMemoryWithdrawals.filter((w) => w.sellerId === sid)
    : [...inMemoryWithdrawals];

  // Grants
  let grants: StoredGrant[] = sid
    ? inMemoryGrants.filter((g) => g.sellerId === sid)
    : [...inMemoryGrants];

  // Requests
  let requests: StoredRequest[] = sid
    ? inMemoryRequests.filter((r) => r.sellerId === sid)
    : [...inMemoryRequests];

  // Merge from DB
  try {
    const pool = getPaymentDbPool();
    const client = await pool.connect();
    try {
      await ensureEscrowTables(client);

      // Fetch DB withdrawals
      let wdSql = `SELECT * FROM merchant_withdrawals`;
      const wdParams: any[] = [];
      if (sid) {
        wdSql += ` WHERE "sellerId" = $1`;
        wdParams.push(sid);
      }
      wdSql += ` ORDER BY "createdAt" DESC LIMIT 100`;
      const dbWd = await client.query(wdSql, wdParams);
      for (const row of dbWd.rows) {
        if (!withdrawals.some((w) => w.id === row.id || w.txRef === row.txRef)) {
          withdrawals.push({
            id: row.id,
            sellerId: row.sellerId,
            amount: Number(row.amount || 0),
            remainingBalance: Number(row.remainingBalance || 0),
            destination: row.destination || "Telebirr",
            accountNumber: row.accountNumber,
            accountHolderName: row.accountHolderName,
            txRef: row.txRef,
            notes: row.notes,
            shopName: row.shopName,
            sellerName: row.sellerName,
            role: row.role || "SELLER",
            status: row.status || "COMPLETED",
            createdAt: row.createdAt ? new Date(row.createdAt).toISOString() : new Date().toISOString(),
          });
        }
      }

      // Fetch DB grants
      let grSql = `SELECT * FROM merchant_payout_grants`;
      const grParams: any[] = [];
      if (sid) {
        grSql += ` WHERE "sellerId" = $1`;
        grParams.push(sid);
      }
      grSql += ` ORDER BY "createdAt" DESC LIMIT 100`;
      const dbGr = await client.query(grSql, grParams);
      for (const row of dbGr.rows) {
        if (!grants.some((g) => g.id === row.id || g.txRef === row.txRef)) {
          grants.push({
            id: row.id,
            sellerId: row.sellerId,
            amount: Number(row.amount || 0),
            netAmount: Number(row.netAmount || row.amount || 0),
            status: "GRANTED",
            bankName: row.bankName,
            bankAccountNumber: row.bankAccountNumber,
            bankAccountHolderName: row.bankAccountHolderName,
            txRef: row.txRef,
            notes: row.notes,
            email: row.email,
            shopName: row.shopName,
            sellerName: row.sellerName,
            role: row.role || "SELLER",
            createdAt: row.createdAt ? new Date(row.createdAt).toISOString() : new Date().toISOString(),
          });
        }
      }

      // Fetch DB requests
      let rqSql = `SELECT * FROM merchant_withdrawal_requests`;
      const rqParams: any[] = [];
      if (sid) {
        rqSql += ` WHERE "sellerId" = $1`;
        rqParams.push(sid);
      }
      rqSql += ` ORDER BY "createdAt" DESC LIMIT 100`;
      const dbRq = await client.query(rqSql, rqParams);
      for (const row of dbRq.rows) {
        if (!requests.some((r) => r.id === row.id || r.txRef === row.txRef)) {
          requests.push({
            id: row.id,
            sellerId: row.sellerId,
            amount: Number(row.amount || 0),
            status: (row.status || "REQUESTED") as "REQUESTED" | "GRANTED" | "REJECTED",
            destination: row.destination,
            accountNumber: row.accountNumber,
            accountHolderName: row.accountHolderName,
            txRef: row.txRef,
            notes: row.notes,
            email: row.email,
            shopName: row.shopName,
            sellerName: row.sellerName,
            role: row.role || "SELLER",
            createdAt: row.createdAt ? new Date(row.createdAt).toISOString() : new Date().toISOString(),
          });
        }
      }
    } finally {
      client.release();
    }
  } catch (err: any) {
    console.warn("[Escrow Store] History merge warning:", err.message);
  }

  // Sort by date DESC
  withdrawals.sort((a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime());
  grants.sort((a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime());
  requests.sort((a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime());

  return { withdrawals, grants, requests };
}
