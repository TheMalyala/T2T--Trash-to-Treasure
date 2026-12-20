export const specs = {
  HDPE: "HDPE-FLK-v1.2",
  BOARDS: "BOARDS-v1.0",
  CARTONS: "CARTONS-v1.0",
  CND: "CND-v1.0",
  RESTRICTED: "RESTRICTED-v1.0",
};
export type Stream = keyof typeof specs;
export type Role =
  | "PRODUCER"
  | "BUYER"
  | "COLLECTOR_DRIVER"
  | "INSPECTOR_RECEIVER"
  | "RESIDENT_CASE_DESK"
  | "FINANCE_ADMIN";
export type PolicyState =
  "ELIGIBLE_TO_LIST" | "BLOCK" | "HOLD" | "REPORT_ONLY" | "ROUTE_TO_SPECIALIST";
export type ExclusionReason =
  "EXCEEDS_RADIUS" | "GRADE_MISMATCH" | "NO_STOCK" | "WINDOW_MISSED";
export type DemandBucket =
  | "open"
  | "held"
  | "in_transit"
  | "pending_inspection"
  | "accepted"
  | "awaiting_buyer_decision"
  | "closed_unfilled";
export type CyberState = "NORMAL" | "ELEVATED_WATCH" | "FROZEN_PENDING_REVIEW";
export const minSources = 3,
  limit = 500,
  policyVersion = "HYD-1",
  pointCap = 100;
export const gps = (s: number) =>
  s < 90 ? "Fresh" : s <= 300 ? "Delayed" : "Stale";
export type GpsFreshness = ReturnType<typeof gps>;
