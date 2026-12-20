export function formatKg(grams: number): string {
  const kg = grams / 1000;
  return `${Number.isInteger(kg) ? kg.toFixed(0) : String(kg)} kg`;
}

export function formatInr(paise: number): string {
  const rupees = paise / 100;
  return new Intl.NumberFormat("en-IN", {
    style: "currency",
    currency: "INR",
    minimumFractionDigits: paise % 100 === 0 ? 0 : 2,
    maximumFractionDigits: 2,
  }).format(rupees);
}

export function formatBp(bp: number | null | undefined): string {
  if (bp === null || bp === undefined) return "Insufficient history";
  const pct = bp / 100;
  return `${Number.isInteger(pct) ? pct.toFixed(0) : pct.toFixed(2).replace(/0$/, "")}%`;
}

export function formatIst(iso: string | null | undefined): string {
  if (!iso) return "Pending";
  const date = new Date(iso);
  if (Number.isNaN(date.getTime())) return "Invalid time";
  return (
    new Intl.DateTimeFormat("en-IN", {
      timeZone: "Asia/Kolkata",
      day: "2-digit",
      month: "short",
      year: "numeric",
      hour: "2-digit",
      minute: "2-digit",
      hour12: false,
    }).format(date) + " IST"
  );
}

export function demandPartitionTotal(buyer: {
  openGrams: number;
  heldGrams: number;
  acceptedGrams: number;
  awaitingDecisionGrams: number;
  closedUnfilledGrams: number;
}): number {
  return (
    buyer.openGrams +
    buyer.heldGrams +
    buyer.acceptedGrams +
    buyer.awaitingDecisionGrams +
    buyer.closedUnfilledGrams
  );
}

export const formatKm = (m: number) => m / 1000 + " km";
export const formatPct = formatBp;
export const payable = (g: number, rate: number) =>
  Math.floor((g * rate + 500) / 1000);
