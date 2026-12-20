# Phase 0 | Foundation

The original ZIP was extracted in inspection/original. React, Vite, TypeScript, Tailwind, PostCSS, Lucide, the aerial visual, glass styles and all four components remain. The previous single-screen App is mounted at /operations for demo inspector/admin roles. URL routing, a persistent simulation badge, session switching and API types were added. Removed the external Google Fonts fetch. Corrected the exception from producer B to C per the master prompt. No original archive was overwritten.

The institution requires Serverpod. Its migrations and Dart tests replace Alembic and pytest. The generated Dart protocol in t2t_client is a generator artifact. There is one user-facing React app. Run the root README commands for reproduction.

## Evidence from Windows

Node 24.21.0, Dart 3.14.3, Flutter 3.50.3 (generator only), Serverpod CLI 4.2.0, Docker engine 29.8.0, Compose 5.5.1. Migration 20261219120209080 applied to t2t_test and t2t_demo.

```text
npm audit
found 0 vulnerabilities

node tools/run.mjs lint
Analyzing t2t_server...
No issues found!

node tools/run.mjs unit
+2: All tests passed!

node tools/run.mjs reset test
Bad state: Reset refused outside t2t_demo

npm run test
 Test Files  1 passed (1)
      Tests  1 passed (1)

node tools/verify.mjs test
PASS test concurrent retries, 409 and one receipt/event/outbox row
PASS persisted identity

node tools/verify.mjs demo --restart-demo
PASS demo concurrent retries, 409 and one receipt/event/outbox row
 Container t2t-demo-1 Restarting
 Container t2t-demo-1 Started
PASS demo database restart preserved session receipt
PASS persisted identity

npm run e2e
  ok 1 tests\foundation.spec.ts:3:1 › session receipt, duplicate, conflict, invalid and anonymous requests (115ms)
  ok 2 tests\foundation.spec.ts:15:1 › role switch persists on reload, mobile and desktop (2.2s)

  2 passed (8.9s)
```

First run failed when Docker stopped and Serverpod's default handler rejected tokens. Restarted the two containers, registered the authentication handler, and reran. Windows application control blocked the optional Relic native DLL. The built-in Dart IO adapter served the passing tests. No application control settings changed. CI workflow is checked in, with local verification only. Live credentials, real deployments and external operations remain disabled.
