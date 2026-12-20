import type {
  Stream,
  Role,
  ExclusionReason,
  PolicyState,
} from "./domain";
export type { Role };
type Entity = { id: string; org: string };
export type Org = { id: string; name: string };
export type User = Entity & { role: Role; isIndependentReviewer: boolean };
export type Site = Entity & { zone: string };
export type SpecVersion = { id: string; stream: Stream };
export type Lot = Entity & { site: string; g: number; spec: string };
export type Request = Lot & { min: number; radius: number; deadline: number };
export type Candidate = {
  id: string;
  g: number;
  m: number;
  stream: Stream;
  excluded?: ExclusionReason;
};
export type Plan = { lines: Candidate[]; freight: number };
export type QuoteRevision = Plan & {
  revision: number;
  rate: number;
  approvals: string[];
};
export type Reservation = { lot: string; g: number; revision: number };
export type OrderLine = {
  party: string;
  g: number;
  accepted: number;
  rate: number;
};
export type Order = Entity & { lines: OrderLine[]; freight: number };
export type Stop = { site: string; at: number };
export type Trip = Entity & { driver: string; stops: Stop[]; active: boolean };
export type GpsPing = { trip: string; seq: number; at: number };
export type QrChallenge = {
  allocation: string;
  stop: string;
  parties: string[];
  g: number;
  expires: number;
};
export type ScaleTicket = { gross: number; tare: number; scale: string };
export type ReceivingRecord = {
  pickup: ScaleTicket;
  receipt: ScaleTicket;
  digest: string;
};
export type Dispute = ReceivingRecord & {
  actor: string;
  line: string;
  g: number;
};
export type DisputeDecision = {
  dispute: string;
  reviewer: string;
  reason: string;
};
export type ProofRecord = { output: number; residue: number };
export type LedgerEntry = {
  from: string;
  to: string;
  amount: number;
  unit: "g" | "paise";
  reverses?: string;
};
export type AuditEvent = {
  actor: string;
  key: string;
  at: number;
  revision: number;
  correlation_id: string;
  action: string;
  payload: string;
};
export type AnomalyFlag = { rule: string; evidence: string; at: number };
export type PolicyDecision = {
  state: PolicyState;
  version: string;
  reason: string;
};
export type CaseTicket = Entity & { cleared: boolean; issue: string };
export type NodeHealth = { node: string; heartbeat: number };
export type RatingRecord = Entity & { at: number; success: boolean };
export type ModelMetrics = { ece: number; brier: number };
