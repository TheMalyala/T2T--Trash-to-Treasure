export function wilson(wins: number, n: number) {
  if (!n) return null;
  const z = 1.96,
    p = wins / n,
    center = p + (z * z) / (2 * n),
    margin = z * Math.sqrt((p * (1 - p) + (z * z) / (4 * n)) / n);
  return [center - margin, center + margin].map((x) =>
    Math.round((10000 * x) / (1 + (z * z) / n)),
  );
}
