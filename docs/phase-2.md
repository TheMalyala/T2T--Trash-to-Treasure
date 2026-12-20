# Phase 2 | Pooling

Run node tools/reservations.mjs against the isolated test database and npm.cmd --prefix t2t-command-ui run e2e. Tests create synthetic records in t2t_test only. Use Buyer → Activity → P01 → Build plan. Data lives in t2t_plan, t2t_listing, t2t_allocation, t2t_capacity and the transactional event and outbox tables. The fixed binding limits are exact grade, 10 km from Madhapur, a pilot morning slot and availability. An unsupported origin fails closed.

Migration 20261219121237452 adds holds, plans and capacity. The worker releases expired reservations. The small solver enumerates up to 14 lots, then a local Python CP-SAT process handles larger pools. The first worker test exposed an Object? cast error, fixed before rerun. Windows initially blocked loading an OR-Tools DLL. The subsequent host Dart tests, host pytest and the full API case succeeded without policy changes.

```text
node tools/run.mjs unit
+4: All tests passed!

node tools/reservations.mjs
PASS stale C leaves demand, A, B and C untouched
PASS 500000 g once, replay, conflict, scoped cancel and one release
PASS two organisations competing for final 100000 g: 200 + 409
Local audit notifications: 18
Local audit notifications: 0
PASS expiry releases exactly once
PASS 16-lot solver through Serverpod with 155000 g partial final allocation

.tools/solver/Scripts/python.exe -m pytest -q tools/test_solver.py
2 passed in 0.30s

npm run e2e
  ok 1 tests\foundation.spec.ts:3:1 › session receipt, duplicate, conflict, invalid and anonymous requests (68ms)
  ok 2 tests\foundation.spec.ts:15:1 › role switch persists on reload, mobile and desktop (1.6s)
  ok 3 tests\market.spec.ts:3:1 › boards, restricted intake, scoped records and independent review (275ms)
  ok 4 tests\pooling.spec.ts:2:1 › private 500 kg quote, hold and cancellation (973ms)
  ok 5 tests\search.spec.ts:2:1 › buyer sees eligible boards and distance exclusion on mobile (614ms)

  5 passed (9.8s)
```

The pilot assumes an agreed fixed price and one shared capacity slot. No external dispatch or payment is performed.
