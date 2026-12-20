# T2T technical stack

| Purpose | Selection | Operational boundary |
| --- | --- | --- |
| Mobile web and operations | React 18, TypeScript, Vite 8, Tailwind 3, Lucide, React Router 7 | One client, responsive layouts, local drafts and role switching |
| HTTP contract | OpenAPI 3, openapi-typescript, openapi-fetch | JSON via Serverpod Web routes. Do not send the local demo proxy key to browsers. |
| Backend | Dart 3.14.3, Serverpod 4.2.0, Serverpod code generation and migrations | One modular server and a separate Dart worker. Flutter 3.50.3 supports generation only. |
| Database | PostgreSQL 17, PostGIS 3.5, Docker Compose | Dedicated demo and test engines. UTC persisted, Asia/Kolkata displayed. |
| Geography | H3 resolution 7 and PostGIS geography | Fixed four-area dataset centred on Madhapur. No commercial geocoding or routing calls. |
| Pooling | Integer Dart enumerator and Python 3.14 OR-Tools CP-SAT | No separate solver service. Bounded local process for 15 to 1000 candidates. |
| Testing | Dart test, pytest, Vitest, Playwright, ESLint, GitHub Actions | Repository scripts and workflow. Hosted runner results require a pushed repository. |
| Reserved for later work | Zod, TanStack Query, idb, qrcode, axe-core | Installed. Availability of a package does not establish correctness of a workflow. |

## Deployment direction

Use Linux containers for the Serverpod API and worker behind a TLS reverse proxy with one origin for the React assets and /api. Use a managed PostgreSQL instance with PostGIS, least-privilege app and migration roles, private database networking, encrypted backups and point-in-time restore. Use private object storage with short-lived signed access for redacted evidence, a managed identity provider, and a secret manager. Export OpenTelemetry to the institution's approved collector. Hosting is flexible. No cloud resources or billable services were created.

Before any live launch replace local demo sessions and the Vite development proxy. The startup guard refuses live mode. Obtain named launch owners, test tenant access, retention, incident response, rate limits and performance, and run a backup/restore rehearsal. No pickup, payment, public submission or reward redemption is authorised. Optional ONNX models remain disabled. Timed auctions remain deferred pending dispute policy.

## Paths and tooling

SDK installations are workspace local. For manual regeneration in PowerShell from the outer workspace use the following.

```powershell
$env:PUB_CACHE="$pwd\.tools\pub-cache"
$env:Path="$pwd\.tools\dart-sdk\bin;$pwd\.tools\flutter\bin;$env:PUB_CACHE\bin;$env:Path"
Set-Location t2t_server
serverpod --no-analytics generate
serverpod --no-analytics create-migration
```

Create a migration only after reviewing intentional schema changes. Keep generated protocol files under version control. Never commit infra/.env or config/passwords.yaml.
