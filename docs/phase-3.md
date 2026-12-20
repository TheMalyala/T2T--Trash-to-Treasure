# Phase 3 | Commercial terms

Run npm.cmd --prefix t2t-command-ui run e2e and node tools/reservations.mjs. Open Buyer → Activity → Build plan, change to Supplier A, submit a counteroffer and return to Buyer. Open Quotes and bids to see relevant requests. Serverpod migration 20261219122041268 stores windows and append-only quote, bid, anomaly and approval history. The winning bid creates a private quote. All affected parties must accept before the reservation transaction. For a single-lot bid window use a request that fits one seller's stock.

Fixed an HTTP status assertion and pending role-switch race. Database query after first successful bid run:

```text
approval|7
bid|3
quote|10

node tools/run.mjs unit
+5: All tests passed!

npm run e2e
  ok 1 tests\foundation.spec.ts:3:1 › session receipt, duplicate, conflict, invalid and anonymous requests (66ms)
  ok 2 tests\foundation.spec.ts:15:1 › role switch persists on reload, mobile and desktop (1.5s)
  ok 3 tests\market.spec.ts:3:1 › boards, restricted intake, scoped records and independent review (221ms)
  ok 4 tests\pooling.spec.ts:2:1 › private 500 kg quote, hold and cancellation (808ms)
  ok 5 tests\search.spec.ts:2:1 › buyer sees eligible boards and distance exclusion on mobile (751ms)
  ok 6 tests\trade.spec.ts:3:1 › private terms, approval invalidation, sealed bids and final reservation (6.5s)
  ok 7 tests\trade.spec.ts:59:1 › a supplier counters and buyer sees both rates (1.0s)

  7 passed (17.0s)
```

Supported direction is supplier competition for a buyer request. Freight and fees are synthetic. The simulator distinguishes beneficial ownership by unique fixture organisation. A repeated-bid flag is recorded, with no automatic sanctions. No real payments or timed open auctions. Only unit price is editable in a counteroffer.
