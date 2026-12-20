import { lines, freight, output, residue, target } from "./seedPilot";
import type { OrderLine, LedgerEntry, AuditEvent } from "./types";
import { payable } from "./format";
export const net = (gross: number, tare: number) => gross - tare;
export function totals(rows = lines, cost = freight) {
  const accepted = rows.reduce((a, l) => a + l.accepted, 0),
    origin = rows.reduce((a, l) => a + l.g, 0),
    material = rows.reduce((a, l) => a + payable(l.accepted, l.rate), 0),
    landed = material + cost,
    covered = output + residue;
  return {
    accepted,
    origin,
    material,
    landed,
    covered,
    unit: accepted ? Math.round((landed * 1000) / accepted) : 0,
    coverage: Math.round((covered * 10000) / accepted),
    yieldBp: Math.round((output * 10000) / covered),
    pending: accepted - covered,
    rejected: origin - accepted,
  };
}
export function entries(rows: OrderLine[] = lines): LedgerEntry[] {
  const t = totals(rows);
  return [
    ...rows.flatMap((l) => [
      { from: l.party, to: "CarrierCustody", amount: l.g, unit: "g" as const },
      {
        from: "BuyerPayable",
        to: l.party,
        amount: payable(l.accepted, l.rate),
        unit: "paise" as const,
      },
    ]),
    { from: "BuyerFreight", to: "Carrier", amount: freight, unit: "paise" },
    {
      from: "CarrierCustody",
      to: "BuyerAccepted",
      amount: t.accepted,
      unit: "g",
    },
    {
      from: "CarrierCustody",
      to: "RejectedRetained",
      amount: t.rejected,
      unit: "g",
    },
    { from: "BuyerAccepted", to: "Output", amount: output, unit: "g" },
    { from: "BuyerAccepted", to: "Residue", amount: residue, unit: "g" },
    {
      from: "BuyerAccepted",
      to: "AwaitingProof",
      amount: t.pending,
      unit: "g",
    },
  ];
}
export function verify(
  rows = lines,
  events: AuditEvent[] = [],
  journal = entries(rows),
) {
  const t = totals(rows);
  if (events.some((e, i) => e.revision !== i + 1)) return "Mismatch · revision";
  if (
    t.origin !== target ||
    rows.some((l) => l.accepted < 0 || l.accepted > l.g) ||
    t.pending < 0 ||
    output + residue + t.pending + t.rejected !== target
  )
    return "Mismatch · mass";
  if (JSON.stringify(entries(rows)) !== JSON.stringify(journal))
    return "Mismatch · postings";
  return "Balanced";
}
