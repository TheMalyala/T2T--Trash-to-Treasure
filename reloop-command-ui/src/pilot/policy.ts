import { limit, policyVersion } from "./domain";
import type { PolicyDecision } from "./types";
export function gate(e?: number, u?: number, l = limit) {
  return e == null || u == null || u < 0
    ? "Hold"
    : e + u <= l
      ? "Pass"
      : e - u > l
        ? "Fail"
        : "Hold";
}
export function policy(reason: string, report = false): PolicyDecision {
  const hazard =
    /bio|hazard|batter|electronic|e-waste|sharps|asbestos|lead paint|solvent|restricted|medical/i.test(
      reason,
    );
  return {
    version: policyVersion,
    reason: reason || "MISSING",
    state: hazard
      ? report
        ? "REPORT_ONLY"
        : "ROUTE_TO_SPECIALIST"
      : /soaked|greas|mold|treated|creosote|slurry|decay|residue|pvc/i.test(
            reason,
          )
        ? "BLOCK"
        : reason === "Verified"
          ? "ELIGIBLE_TO_LIST"
          : "HOLD",
  };
}
