# Phase 1 | Local pilot

The Serverpod migration 20261219120800553 adds listings and H3 areas. market.dart implements intake, independent review, restricted stream policy, ST_DWithin and the fixed Madhapur route matrix. The mobile client in Market.tsx adds service tiles, manual photo correction, offline local drafts, activity, offers and requests. Search shows only reviewed offers, plus eligible requests. Maps suppress areas below three distinct organisations. No photo is uploaded. Booking, AI, live routing and specialist integrations remain disabled. No manual drill catalogue was found in the T2T handoff files. The blueprint references 57 without listing their IDs. Assignment is blocked until it is supplied.

Run the README setup and npm.cmd --prefix t2t-command-ui run e2e.

```text
Analyzing t2t_server...
No issues found!

  ok 1 tests\foundation.spec.ts:3:1 › session receipt, duplicate, conflict, invalid and anonymous requests (114ms)
  ok 2 tests\foundation.spec.ts:15:1 › role switch persists on reload, mobile and desktop (3.5s)
  ok 3 tests\market.spec.ts:3:1 › boards, restricted intake, scoped records and independent review (534ms)
  ok 4 tests\search.spec.ts:2:1 › buyer sees eligible boards and distance exclusion on mobile (1.2s)

  4 passed (12.0s)

docker compose -f infra/compose.yaml exec -T test psql -U postgres -d t2t_test -Atc "SELECT sum(grams) FROM t2t_listing WHERE code IN ('W1','W2'); SELECT count(*) FROM t2t_listing WHERE form NOT IN ('Wood boards','HDPE'); SELECT count(*) FROM t2t_listing WHERE revision=2 AND state='Eligible';"
200000
0
2
```

The review count accumulates when running against an existing test database.
