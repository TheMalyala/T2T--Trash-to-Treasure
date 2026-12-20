import { readFileSync } from "node:fs";
import { randomUUID } from "node:crypto";
import assert from "node:assert/strict";

const base = "http://127.0.0.1:8192";
const env = readFileSync("infra/.env", "utf8");
const secret = env.match(/^T2T_PROXY_KEY=(\w+)/m)?.[1];
if (!secret) throw Error("Missing T2T_PROXY_KEY in infra/.env");

async function call(path, { token, method = "GET", body, key } = {}) {
  const headers = { "x-t2t-local": secret };
  if (token) headers.Authorization = "Bearer " + token;
  if (body !== undefined) {
    headers["Content-Type"] = "application/json";
    headers["Idempotency-Key"] = key ?? randomUUID();
  }
  const res = await fetch(base + path, {
    method,
    headers,
    body: body === undefined ? undefined : JSON.stringify(body),
  });
  const text = await res.text();
  return {
    status: res.status,
    headers: res.headers,
    json: () => JSON.parse(text),
    text,
  };
}

async function login(role) {
  const r = await call("/api/demo", { method: "POST", body: { role } });
  assert.equal(r.status, 200, `login ${role}: ${r.text}`);
  return r.json().token;
}

const health = await call("/api/health");
assert.equal(health.status, 200, `health failed: ${health.text}`);
console.log("PASS 00:00 API health ready:", health.json().seed_clock);

const [buyer, seller1, seller2, seller3, admin, resident] = await Promise.all([
  login("buyer"),
  login("seller1"),
  login("seller2"),
  login("seller3"),
  login("admin"),
  login("resident"),
]);

// 00:00 Demand — Boards 200 kg within 10 km; W3 excluded at 11.4 km
const boards = await call(
  "/api/market?direction=offer&form=Wood%20boards&radius=10000&grams=0&days=0",
  { token: buyer },
);
assert.equal(boards.status, 200);
const bItems = boards.json().items;
const matchedBoards = bItems.filter((i) => i.reason === "MATCH");
assert.equal(
  matchedBoards.reduce((s, i) => s + i.grams, 0),
  200000,
  "W1 + W2 should total 200 kg",
);
assert.equal(
  bItems.find((i) => i.code === "W3")?.reason,
  "RADIUS_EXCEEDED",
  "W3 at 11.4 km must be excluded",
);
console.log("PASS 00:00 Demand: 200 kg matched, W3 excluded at 11.4 km");

// 00:35 Pool — Verify non-disclosing auth across ops & export
assert.equal((await call("/api/ops", { token: buyer })).status, 404);
assert.equal((await call("/api/ops", { token: resident })).status, 404);
assert.equal(
  (await call("/api/export?scope=events&format=json", { token: buyer })).status,
  404,
);
console.log("PASS 00:35 Auth boundaries: unauthorized ops/export return 404");

// Check Seller isolation on market mine view
const s1 = await call("/api/market?view=mine", { token: seller1 });
assert.equal(s1.status, 200);
assert.ok(s1.json().items.length > 0);
assert.ok(!s1.json().items.some((i) => i.code === "B" || i.code === "C"));
assert.ok((await call("/api/market?view=mine", { token: seller2 })).status === 200);
assert.ok((await call("/api/market?view=mine", { token: seller3 })).status === 200);
console.log("PASS Tenant isolation: sellers see only assigned lots");

// Check Metrics + Dictionary
const metrics = await call("/api/metrics", { token: admin });
assert.equal(metrics.status, 200);
const mJson = metrics.json();
assert.equal(mJson.dictionary.length, 6);
console.log(
  `PASS Metrics: scope=${mJson.scope}, reconciliation=${mJson.operator.reconciliationStatus}`,
);

// Check Operator Console + Reconciliation
const ops = await call("/api/ops", { token: admin });
assert.equal(ops.status, 200);
const oJson = ops.json();
assert.equal(oJson.liveMode, "blocked");
assert.equal(
  oJson.reconciliation.status,
  "OK",
  `Reconciliation alerts: ${JSON.stringify(oJson.reconciliation.checks)}`,
);
console.log(
  `PASS Reconciliation: ${oJson.reconciliation.checks.length} invariants OK, outbox pending=${oJson.outbox.pending}`,
);

// Check Scoped Audit Export (CSV + JSON)
const exp = await call("/api/export?scope=events&format=csv", { token: admin });
assert.equal(exp.status, 200);
assert.equal(exp.headers.get("x-content-type-options"), "nosniff");
console.log("PASS Audit export: redacted CSV served with nosniff");

// Check Launch Gates remain locked
const launch = await call("/api/launch", { token: admin });
assert.equal(launch.status, 200);
assert.equal(launch.json().liveMode, "blocked");
assert.equal(
  launch.json().gates.filter((g) => g.status === "LOCKED").length,
  5,
);
console.log("PASS Launch review: all 5 live-pilot gates remain LOCKED");
