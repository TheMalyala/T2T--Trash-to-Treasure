import type { DemandBucket } from "./domain";
export function demand(
  target: number,
  parts: Partial<Record<DemandBucket, number>>,
) {
  const result: Record<DemandBucket, number> = {
    open: 0,
    held: 0,
    in_transit: 0,
    pending_inspection: 0,
    accepted: 0,
    awaiting_buyer_decision: 0,
    closed_unfilled: 0,
    ...parts,
  };
  if (
    Object.values(result).some((x) => !Number.isSafeInteger(x) || x < 0) ||
    Object.values(result).reduce((sum, x) => sum + x, 0) !== target
  )
    throw Error("Mismatch · demand");
  return result;
}
