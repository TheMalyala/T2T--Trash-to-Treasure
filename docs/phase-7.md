# Phase 7 | Operations, metrics, audit export and launch readiness

Completes the remaining M4 blueprint items and adds M5 launch-gate visibility without enabling live operations or adding external dependencies. No database schema migration was required; all queries run against existing Serverpod tables from Phases 0–6 (`t2t_listing`, `t2t_allocation`, `t2t_plan`, `t2t_capacity`, `t2t_trip`, `t2t_ledger`, `t2t_event`, `t2t_outbox`, `t2t_incident`, `t2t_report`, `t2t_assessment`).

## Implemented

- **Backend (`t2t_server/lib/src/ops.dart`)** wired through `api.dart`, `market.dart` and `bin/main.dart`:
  - `GET /api/ops` (restricted to `admin`, `finance`, `inspector`, `caseDesk`; non-disclosing `404` otherwise): 5 reconciliation invariants (negative stock, negative capacity, offer-hold vs active-allocation mismatch, received trip mass balance, duplicate payable entries), `dispatchPaused` alert flag, outbox queue backlog (`> 300 s` stale detection), case backlog, and rolling redacted endpoint latency (`p95Ms` vs `500 ms` read / `2000 ms` plan targets).
  - `POST /api/command` action `retryOutbox` (`admin`/`finance` only): idempotent local audit notification retry on `session.created` outbox entries (no external calls).
  - `GET /api/metrics`: role-scoped Producer, Buyer (with full demand accounting partition: open, held, accepted, awaiting decision, closed unfilled), Two-sided history (95% Wilson CI reusing `quality.dart`), Community coarse H3 zones (`>= 3` distinct orgs/reporters kept separate), Operator recovery coverage/yield, and the 6-entry Metric Dictionary with window, denominator, owner and refresh time. Missing denominators report `Insufficient history`.
  - `GET /api/export?scope=events|ledger|cases|assessments&format=json|csv`: role- and organisation-scoped redacted audit export with `x-content-type-options: nosniff`, `content-disposition: attachment`, `cache-control: no-store`, and RFC 4180 CSV formula-injection neutralization (`csvCell`).
  - `GET /api/launch`: 5 Blueprint p. 23 pilot launch gates (`LOCKED`) plus runtime guard (`ENFORCED`, `liveMode: "blocked"`).
- **Contract & client**: Updated `contracts/t2t.yaml` and regenerated `t2t-command-ui/src/api.generated.ts` via `openapi-typescript`.
- **Frontend**:
  - `t2t-command-ui/src/format.ts`: integer grams → kg, integer paise → ₹ INR, basis points → % (with `Insufficient history`), UTC → `Asia/Kolkata` (`IST`), demand partition invariant helper.
  - `t2t-command-ui/src/Ops.tsx`: `MetricsView` (`/metrics`), `OpsView` (`/ops`), `LaunchView` (`/launch`) with explicit text status labels (`PASS`/`ALERT`/`LOCKED`/`ENFORCED`), screen-reader summaries for the demand partition bar, horizontally scrollable tables, and `360px` mobile-safe responsive grid.
  - `t2t-command-ui/src/Market.tsx`: wired `/metrics`, `/ops`, `/launch`, plus Blueprint aliases `/cases` (civic queue), `/review` (inspection queue), and `/orders/:id` (trip/receipt breakdown).
- **Tests & failure drill**:
  - `t2t_server/test/ops_test.dart`: 7 Dart unit tests (CSV formula neutralization, p95 math, export authorization matrix, reconciliation alert pause, launch gates, bounded telemetry, metric dictionary metadata).
  - `t2t-command-ui/src/ops.test.ts`: 5 Vitest unit tests (kg/INR/bp/IST edge formatting, demand partition total).
  - `t2t-command-ui/tests/ops.spec.ts`: Playwright E2E + `@axe-core/playwright` accessibility checks at `1280×800` and `360×740`, auth negative checks (`404`/`422`), CSV `nosniff`, and launch gates verification.
  - `tools/drill.mjs`: repeatable Blueprint failure-drill script verifying demand exclusion (`W3` at `11.4 km`), tenant isolation, auth boundaries, reconciliation invariants, metrics dictionary, CSV export, and locked launch gates against `t2t_test`.

## Verification executed (no Docker required)

```text
npm.cmd --prefix t2t-command-ui run generate
../contracts/t2t.yaml → src/api.generated.ts [59ms]

node tools/run.mjs lint
Analyzing t2t_server...
No issues found!

node tools/run.mjs unit
+16: All tests passed!

npm.cmd --prefix t2t-command-ui run lint
(eslint src passed with 0 errors)

npm.cmd --prefix t2t-command-ui test
Test Files  2 passed (2)
     Tests  6 passed (6)

npm.cmd --prefix t2t-command-ui run build
✓ built in 507ms
```

## Live Docker, drill and E2E verification

Docker Engine `29.10.2` running with `t2t-test-1` and `t2t-demo-1` healthy; Serverpod APIs live on `127.0.0.1:8192` (`t2t_test`) and `127.0.0.1:8092` (`t2t_demo`).

Issues caught and fixed by live `@axe-core/playwright` testing:
1. Added `<header className="demo">` (`Foundation.tsx`), `<main className="shell">` and named `<nav aria-label="Primary navigation">` (`Market.tsx`) to resolve `landmark-one-main` and `region` findings.
2. Added `tabIndex={0}`, `role="region"` and `aria-label` to `.table-scroll` containers (`Ops.tsx`) to resolve `scrollable-region-focusable`.
3. Overrode legacy `index.css` rules (`main { pointer-events: none; }`, `section { display: flex; }`, `header { padding: ... }`) with `.market main.shell`, `.market section` (`market.css`) and `header.demo` (`foundation.css`).

```text
node tools/verify.mjs test
PASS test concurrent retries, 409 and one receipt/event/outbox row
PASS persisted identity

node tools/drill.mjs
PASS 00:00 API health ready: 2026-12-19T04:30:00Z
PASS 00:00 Demand: 200 kg matched, W3 excluded at 11.4 km
PASS 00:35 Auth boundaries: unauthorized ops/export return 404
PASS Tenant isolation: sellers see only assigned lots
PASS Metrics: scope=pilot-wide (ops), reconciliation=OK
PASS Reconciliation: 5 invariants OK, outbox pending=7
PASS Audit export: redacted CSV served with nosniff
PASS Launch review: all 5 live-pilot gates remain LOCKED

npm.cmd --prefix t2t-command-ui run lint
(eslint src passed with 0 errors)

npm.cmd --prefix t2t-command-ui run build
✓ built in 1.19s

npm.cmd --prefix t2t-command-ui run e2e
  ok  1 tests\civic.spec.ts:28:1 › report-only incidents, specialist isolation, privacy, caps and reversals (3.6s)
  ok  2 tests\delivery.spec.ts:28:1 › handover, stale GPS, single use, partial receipt and separate evidence (2.8s)
  ok  3 tests\foundation.spec.ts:3:1 › session receipt, duplicate, conflict, invalid and anonymous requests (80ms)
  ok  4 tests\foundation.spec.ts:24:1 › role switch persists on reload, mobile and desktop (1.6s)
  ok  5 tests\market.spec.ts:3:1 › boards, restricted intake, scoped records and independent review (357ms)
  ok  6 tests\ops.spec.ts:5:1 › ops console, metrics, scoped audit export, launch gates and accessibility (3.9s)
  ok  7 tests\pooling.spec.ts:2:1 › private 500 kg quote, hold and cancellation (1.1s)
  ok  8 tests\quality.spec.ts:3:1 › manual uncertainty recheck affects only dependent plans (1.5s)
  ok  9 tests\search.spec.ts:2:1 › buyer sees eligible boards and distance exclusion on mobile (998ms)
  ok 10 tests\trade.spec.ts:3:1 › private terms, approval invalidation, sealed bids and final reservation (6.8s)
  ok 11 tests\trade.spec.ts:100:1 › a supplier counters and buyer sees both rates (1.4s)

  11 passed (30.0s)
```

Note: Live operations, real payments, external dispatch, AI inference and public civic submissions remain disabled until named owners approve each gate in `/launch`.
