import { candidates } from "./seedPilot";
import type { Candidate } from "./types";
export function match(
  stream: string,
  radius: number,
  window = true,
  missing = "",
): Candidate[] {
  return [
    ...candidates,
    { id: "H1", stream: "HDPE" as const, g: 500000, m: 6300 },
  ].map((c) => ({
    ...c,
    excluded:
      c.stream !== stream
        ? "GRADE_MISMATCH"
        : c.id === missing
          ? "NO_STOCK"
          : c.m > radius
            ? "EXCEEDS_RADIUS"
            : !window
              ? "WINDOW_MISSED"
              : undefined,
  }));
}
export function reserve(
  pool: Candidate[],
  approvals: string[],
  missing: string,
) {
  const failed = pool.find((c) => c.excluded || c.id === missing);
  if (
    failed ||
    !["Buyer", "Producer A", "Producer B"].every((a) => approvals.includes(a))
  )
    return { error: failed?.id || "Approval required", holds: [] };
  return { error: "", holds: pool.map((c) => ({ lot: c.id, g: c.g })) };
}
