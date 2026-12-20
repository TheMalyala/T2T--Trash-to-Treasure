# Phase 5 | Simulated receipt and recovery

Migration 20261219123243513 adds trips, separate ledger entries and committed quantities. Run npm.cmd --prefix t2t-command-ui run e2e -- delivery.spec.ts. The browser test inserts a separate synthetic 500 kg HDPE fixture in t2t_test, then uses the API for every transition. In the app start from Buyer → Activity → P01 → Build plan → Confirm reservation → Assign pilot driver. Open Activity → Trips and receipts as Driver, then Inspector. The one-time code is available only to the driver and must be communicated to the receiver. Use the exact ticket weight and receiver grade, then record facility evidence separately. GPS age never transfers custody.

```text
node tools/run.mjs unit
+9: All tests passed!

  ok 1 tests\delivery.spec.ts:5:1 › handover, stale GPS, single use, partial receipt and separate evidence (4.7s)
  1 passed (11.6s)
```

Assertions include 60000 + 90000 + 138000 paise, 480000 accepted, 20000 rejected, fill 9600 bp, coverage 9375 bp, yield 9000 bp, output 405000 g. The database assertion sums verified output, residue, unproven mass and the rejected share to 500000 g. The test confirms the linked replacement can only be opened once.

The pilot uses a single consolidated stop, one assigned driver and receiver, and a single facility receipt. No external money moves. A grade mismatch stops the receipt pending review. Separate real-world route scheduling, an offline background queue, digital signature verification and live evidence integrations are not enabled.
