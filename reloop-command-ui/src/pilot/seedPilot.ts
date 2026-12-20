import type { OrderLine, Candidate } from "./types";
export const lines: OrderLine[] = [100000, 150000, 250000].map((g, i) => ({
  party: "Producer " + "ABC"[i],
  g,
  accepted: i === 2 ? 230000 : g,
  rate: 600,
}));
export const freight = 60000,
  output = 405000,
  residue = 45000,
  target = 500000,
  boardTarget = 200000,
  radius = 10000;
export const candidates: Candidate[] = [
  [120000, 4200],
  [80000, 8700],
  [90000, 11400],
].map(([g, m], i) => ({ id: "W" + (i + 1), g, m, stream: "BOARDS" }));
