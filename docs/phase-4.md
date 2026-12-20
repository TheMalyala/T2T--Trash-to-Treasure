# Phase 4 | Inspection evidence

Migration 20261219122812302 creates an append-only assessment history. Run node tools/run.mjs unit and npm.cmd --prefix t2t-command-ui run e2e. Select Inspector → Activity → Quality records. Record 251000 g gross and 1000 g tare on lot C with scale validity checked. Use 460 ± 70 and 410 ± 50 bp against grade A. The photo model is disabled. Only the affected draft is flagged. Rebuilding is a buyer action, preserving the earlier terms and approvals.

```text
node tools/run.mjs unit
+7: All tests passed!

  ok 5 tests\quality.spec.ts:3:1 › manual uncertainty recheck affects only dependent plans (1.3s)
  8 passed (18.9s)

SELECT lot,revision,declared,assessed,outcome FROM t2t_assessment ORDER BY id DESC LIMIT 2
C|46|A|A|Pass
C|45|A|A|Review
```

The protocol uses one synthetic procedure and grade ladder per form. Profiles derive from verified receipts by site organisation, form and spec. Sampling rule v1 uses a five-observation recent window, a minimum history of ten, and a 20 percentage point deterioration threshold. Profile values do not waive mandatory checks. The local grade rate card includes only the contracted grade. A different grade requires review. Full dispute and independent appeal tooling, machine vision and model validation remain outside the implemented manual flow.
