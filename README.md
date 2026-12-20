# T2T · Trash to Treasure

Account for every kilogram after delivery. *(Formerly ReLoop/KiloTrace.)*

## Full-stack local run (React + Tailwind v4 + Express + PostgreSQL)

Ensure PostgreSQL (`t2t_app` database) is running (for example via Docker container `reloop-demo-1` on `127.0.0.1:55432`). Configure `backend/.env` from `backend/.env.example` if using custom credentials (or keep `infra/.env` locally).

Start the PostgreSQL REST API in terminal 1:

~~~powershell
Set-Location backend
npm.cmd install
npm.cmd start
~~~

Start the Vite frontend in terminal 2:

~~~powershell
Set-Location reloop-command-ui
npm.cmd install
npm.cmd run dev
~~~

Open http://127.0.0.1:5197:
- `/` — Aerial live network home
- `/how-it-loops` — 5-step traceability loop + live PostgreSQL stats
- `/features` — Full feature directory (QR & AI Scan, Quality Assessment, Policy Library, etc.)
- `/app/<view>` — Persistent workspace with left sidebar, dark/light theme, and EN / తెలుగు / हिन्दी support

## Legacy standalone pilot notes

Use Node 24. From the repository root in PowerShell, find the web project and run the following commands.

~~~powershell
$ui = (Get-ChildItem -Directory -Filter '*-command-ui').FullName
Set-Location -LiteralPath $ui
npm.cmd ci
npm.cmd run dev
~~~

Open http://127.0.0.1:5197 to enter the workspace directly as Buyer, or visit /login to switch roles. Every identity and amount is fictional. Run the following checks in the web folder. The standalone browser test launches a Vite preview on port 4276 and uses Edge with substitute tiles.

~~~powershell
npm.cmd run typecheck
npm.cmd run lint
npm.cmd test
npm.cmd run build
npm.cmd run smoke
~~~

## Route map and roles

- /login selects an account. / has the scenarios and tools. Use the account icon to switch identities. Reset Demo Data in the header clears the local pilot namespace and drafts and returns home.
- /explore shows aggregate zones. /market lists pilot offers. Producers A, B and C use /lots/new. Buyers use /requests/new. Both use /circular-services. /construction checks bulk intake.
- /plans/boards compares two pickup sequences. /scan and /trips/HYD-07 use Driver and Inspector for paired handovers.
- /orders and /orders/hdpe show settlement. Reviewer decides contested shares. Finance and Administrator can inspect /ledger and /console. /quality-security redirects to /console. Buyer and producers can view /analytics.
- Resident and Case desk use /cases. /legal lists owner-supplied pilot references.

## Walkthrough

1. Choose Buyer and open Boards. W1 and W2 supply 120 and 80 kg. W3 exceeds 10 km. Approve the same version as Buyer, Producer A and Producer B. Return as Buyer. Simulate W2 stock loss, restore it and reserve both lots together.
2. Open the HDPE order as Buyer. Inspect the three shares and the ₹2,880 subtotal, ₹600 freight, ₹3,480 landed total and ₹7.25 per accepted kg. Proof covers 450 of 480 kg. The carrier holds the other 20 kg. Close the gap or approve a linked replacement. To test a dispute first, upload a synthetic image before choosing a gap action, then switch to Reviewer.
3. Open the ledger and export filtered rows. Compare the Producer A export with the Buyer export. Check the console as Administrator and review Wilson intervals in analytics as Buyer.

The optional sorting assistant uses the local Vite endpoints /pilot-sort and /pilot-policy. If GEMINI_API_KEY is enabled in the web folder's .env.local, descriptions and reduced images may be sent to Google. Use fictional data only. The standalone mode stores records locally. To open the separate connected workspace, sign in and use /?connected. Return with /?hub.

## Connected workspace

The renamed Compose project uses fresh T2T volumes. Existing installations need a separate data migration. Do not start both stacks on the same ports. Run setup before using the proxy. The setup script adds compatible environment names for prior local settings. Return to the outer project directory first.

Local development uses the Serverpod framework. No third-party API keys are needed. This is a demo with live mode locked.

```mermaid
flowchart LR
  React[React mobile and operations] -->|OpenAPI HTTPS in deployment| API[Serverpod Dart REST routes]
  API -->|transactions| DB[(PostgreSQL 17 and PostGIS 3.5)]
  Worker[Dart outbox worker] --> DB
```

The Windows SDKs installed for this workspace live in .tools. Node 24 and Docker Desktop with Linux containers must be running. For a fresh checkout provide Dart 3.14.3 on PATH. Flutter 3.50.3 and serverpod_cli 4.2.0 are needed for changing models. Secrets are generated locally and ignored by git. Keep infra/.env and the server config/passwords.yaml together for a persistent demo volume.

## Start from the outer project directory

```powershell
$ui = (Get-ChildItem -Directory -Filter '*-command-ui').FullName
python -m venv .tools/solver
.tools/solver/Scripts/python.exe -m pip install -r tools/requirements.lock
node tools/setup.mjs
docker compose -f infra/compose.yaml up -d --wait
node tools/run.mjs install
npm.cmd --prefix $ui ci
node tools/run.mjs api
```

In separate terminals run the following commands.

```powershell
node tools/run.mjs worker
npm.cmd --prefix $ui run dev
```

Open http://127.0.0.1:5197 and choose Inspector to open the dashboard. Choose Buyer, Activity and P01 to build the 500 kg plan. The demo matrix starts at Madhapur. Only grade-matching stock at most 10 km away qualifies. The worker releases expired holds. Python 3.14 runs a bounded local OR-Tools adapter for pools larger than 14 lots. Keep all services behind a local firewall. The development Vite proxy adds the random local header. Never expose that proxy or the development API publicly. The operations map is illustrative, including simulated locations, weather and trend lines. Only use synthetic data. The worker emits local PostgreSQL audit notifications and makes no external calls.

## Verify

Start a separate test API with `node tools/run.mjs api test`. The isolated t2t_test database uses tmpfs and is erased by stopping its container. The demo database uses a persistent volume.

```powershell
node tools/run.mjs lint
node tools/run.mjs unit
node tools/verify.mjs test
node tools/reservations.mjs
.tools/solver/Scripts/python.exe -m pytest -q tools/test_solver.py
node tools/verify.mjs demo --restart-demo
node tools/run.mjs reset test
npm.cmd --prefix $ui run generate
npm.cmd --prefix $ui run lint
npm.cmd --prefix $ui test
npm.cmd --prefix $ui run build
npm.cmd --prefix $ui run e2e
```

The test reset command must exit nonzero with "Reset refused outside t2t_demo". The restart check briefly interrupts only the demo DB. Edge is used on Windows and Playwright Chromium on Linux. Stop local processes with Ctrl+C then run `docker compose -f infra/compose.yaml down`. Never use volume deletion for normal shutdown.

See docs/phase-0.md for evidence and .github/workflows/checks.yml for CI.

