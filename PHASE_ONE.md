# T2T phase one verification matrix

Paths beginning with src are relative to the Vite project. Done indicates the listed scope was exercised or inspected. A route visit checks rendering or redirection. It cannot verify all actions, accessibility or security properties.

| Brief | Implementation | Status and evidence or outstanding work |
|---|---|---|
| 0 Audit, existing stack, milestones | DECISIONS.md, package.json, .tools/M0–M8.tar | Done for local checkpoints and build gates. No Git commits. |
| 0 Single data source | src/config, src/data/seed | Partial. Additional display constants remain in components. |
| 1 Branding and permanent demo context | index.html, src/Hub.tsx, src/SignIn.tsx, contracts/t2t.yaml, tools | Partial. Clean source search. Locked web and server paths remain. Connected screens need a separate visual pass. |
| 2 Tokens, glass, typography, status | tailwind.config.js, src/phase.css, src/hub.css | Partial. Some inherited styles and status text lack uniform icons. |
| 2 Motion and narrow layouts | src/Hub.tsx, src/Shared.tsx, src/phase.css, smoke.cjs | Partial. Spotlight, magnetic controls, tab motion and 360 px checks. No comprehensive motion or target-size audit. |
| 3.1 Internal units and display | src/lib/format.ts, src/domain/finance.ts | Partial. Integer line payables tested. Legacy drafts retain local date strings and inline conversions. |
| 3.2 Types and constants | src/types/index.ts, src/config/domain.ts | Partial. All listed type names present. Some components retain local types. |
| 3.3 Storage, reset, drafts | src/domain/store.ts, src/Workspace.tsx, src/Intake.tsx | Partial. Browser reset and drafts. Some direct storage reads and separate event histories remain. |
| 3.4 Role and object checks | src/access.ts, src/Hub.tsx, src/Orders.tsx, src/Trust.tsx | Partial. Producer isolation and independent decisions tested. No universal org or action reducer. |
| 3.5 Atomicity and replay | src/domain/store.ts, src/domain/match.ts | Partial. Stale W2 blocks both holds. Replay conflict tested. Keys and transactional writes do not cover every action. |
| 3.6 Modes | src/main.tsx, src/Trust.tsx | Partial. VITE_APP_MODE=LIVE refuses startup. No live identity adapter. |
| 4 Routes, aliases and shell | src/Hub.tsx, src/Sidebar.tsx, src/config/navigation.ts | Partial. All 17 canonical routes visited with 11 identities. Parameterized resources are limited to known fixtures. |
| 5 Reusable controls | src/Shared.tsx, src/WorkflowStepper.tsx, src/Workspace.tsx | Partial. Dialogs, tabs, demand bars and counters. Several requested named primitives remain inline. |
| 5.1 Stages and exceptions | src/WorkflowStepper.tsx | Partial. Eight stages, four branches and arrow keys. Static timings and vertical layout. |
| 6.1 Home | src/Hub.tsx, src/config/navigation.ts | Done for the scenario bar, tagline, 12 tools and secondary links. |
| 6.2 Login | src/SignIn.tsx, src/access.ts | Partial. Validated demo credentials and identity selector. Separate identities use a selector instead of grouped role chips. |
| 6.3 Explore | src/Explore.tsx, src/data/seed/zones.ts | Partial. MapLibre, coarse layers, filters, rewards, drawer and replay. Live tiles and complete bidirectional highlighting unverified. |
| 6.4 QR and screening | src/Workspace.tsx, src/Intake.tsx, src/domain/photo.ts | Partial. Dual manual handover and revocation passed. No camera decoding or validated category and bounding model. |
| 6.5 Lot intake | src/Intake.tsx, src/domain/policy.ts | Partial. Drafts, segregation, upload and decisions. Full metric-specific verification and specialist packet creation remain. |
| 6.6 Reverse requests | src/Intake.tsx, src/domain/match.ts | Partial. Editable extraction, validation, pooling, road exclusions and alert. Limited language parser and simulated stock. No general optimizer. |
| 6.7 Negotiation | src/Workspace.tsx, src/domain/match.ts, src/domain/demand.ts | Partial. Rate revisions, same-version approvals, alternate stop order, atomic pool. No quantity or slot revisions. Bidding disabled. |
| 6.8 Trip | src/Workspace.tsx, src/Chains.tsx, src/Explore.tsx | Partial. Local keys, GPS controls, manual sign-off, vehicle change and closure. Device identity and scale tickets simulated. |
| 6.9 Orders | src/Orders.tsx | Partial. Status, time, stream, search and role scope. Supplemental fixtures lack full summaries and actions. |
| 6.10 Order detail | src/Orders.tsx, src/domain/finance.ts | Partial. HDPE shares, receiving, print, timeline, proof, gap and dispute. Other orders are summaries. Print layout and support handoff need review. |
| 6.11 Services | src/Intake.tsx | Partial. Asset tabs and custody progression. No dedicated double-entry asset accounts or dated condition image history. |
| 6.12 Construction | src/Intake.tsx, src/domain/policy.ts | Partial. Capacity, access, crew, purity and hazards. Soil and metal shares lack buyer-specific thresholds. |
| 6.13 Standards | src/Trust.tsx, src/domain/policy.ts | Partial. Material tabs, gate sliders, pilot standards. No full per-stream matrix. |
| 6.13 Transactions | src/Trust.tsx, src/Orders.tsx | Partial. Shared ledger and timeline. Incomplete stop-specific signatures and audit hash history. |
| 6.13 Nodes | src/Trust.tsx, src/domain/store.ts | Partial. Heartbeat, queue retry, rate simulation, route freeze. Incomplete watchdog and probe telemetry. |
| 6.13 Rules | src/domain/alarms.ts, src/Trust.tsx | Partial. Eight seed families and human outcomes. Some signals are simulated counters. No continuous baseline estimation. |
| 6.13 Ledger tab | src/Trust.tsx | Done for shared cards and full ledger link. |
| 6.14 Ledger | src/Trust.tsx, src/domain/finance.ts | Partial. Filtered exports, journal snapshots and checks. Limited expiry fixtures and revision trees. No universal linked reversal mechanism. |
| 6.15 Analytics | src/Analytics.tsx, src/domain/wilson.ts | Partial. Perspectives, windows, dictionary, five tabs, Wilson bands and reconciliation. Several metrics are illustrative and independent of window. Incomplete ratings and calibration histories. |
| 6.16 Cases | src/Trust.tsx, src/Intake.tsx | Partial. Private report, matching and two-step municipal closure. No authenticated specialist packet release. |
| 6.16 Legal | src/Trust.tsx | Partial. Verification note and approval history. No supplied Consent Manager date or live activation. |
| 7 Seeds | src/data/seed, src/access.ts, src/Orders.tsx, src/domain/alarms.ts | Partial. Users, streams, order states and rule fixtures exist across multiple files. |
| 8 Boards | src/data/seed/pilot.ts, src/domain/match.ts, src/Workspace.tsx | Done for 200 kg pool, road exclusion and three approvals. |
| 8 HDPE | src/data/seed/pilot.ts, src/Orders.tsx, src/domain/finance.ts | Done for canonical amounts, proof reconciliation and explicit gap choices. Replacement terms load into a linked draft. |
| 9.1 Policy and 9.2 grading | src/domain/policy.ts, src/Intake.tsx | Partial. Five decisions and tested impurity intervals. Full thresholds by metric remain. |
| 9.3 Disputes | src/Orders.tsx | Partial. C's contested share, signed-in independent decision, three remedies and appeal. No arbitrary line splits or witnessed return workflow. |
| 9.4 Invariants | src/domain/finance.ts, src/domain/demand.ts, src/domain/wilson.ts, src/domain/scenarios.test.ts | Partial. Tested mass, demand, postings, GPS, net and confidence. Journal history is browser-editable. |
| 10 Security | SECURITY_NOTES.md, src/access.ts, src/domain | Partial. Prototype controls only. See security boundary. |
| 11 Splitting, tests, accessibility | smoke.cjs, accessibility.cjs, src/domain/*.test.ts, vite.config.ts | Partial. Browser smoke, frontend and Dart tests. Large lazy map chunk. Lighthouse scores unmeasured. |
| 12 Docs | README.md, DECISIONS.md, SECURITY_NOTES.md | Done. |
| 13 Prohibitions | Cross-cutting | Partial. Remaining duplicated display values, legacy storage and access gaps are documented above. |
| 14 Milestones | .tools, DECISIONS.md | Done for local checkpoint sequence. Feature coverage varies as listed. |
| 15 Definition of done | This report + [docs/phase-1-delta-audit.md](docs/phase-1-delta-audit.md) | Delta pass (D0–D8) completed: rebrand sweep clean, `StatusBadge`/`ConfirmModal`/`PromptModal`/`ThresholdBar` primitives added, 6 grouped role chips on `/login`, offline policy fallback, mutually exclusive split/single-source toggles, multi-alert waitlist, C&D soil/metal thresholds, separate asset custody ledger + overdue badges, plan cost card + slot revisions, structured `/scan` AI panel, named stale-GPS card, dispute reason codes + `correlation_id`, CSV formula neutralization, Live Nodes watchdogs, Alarms precision/overturn %, Reliability curve SVG, Metric Dictionary drawer, `contracts/t2t.yaml` extended, `accessibility.cjs` expanded to 12 routes. Connected Serverpod Docker checks remain gated on aligning legacy `reloop-*` containers to `t2t_*`. |
