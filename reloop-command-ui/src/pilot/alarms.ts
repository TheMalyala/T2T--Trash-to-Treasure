import { read } from "./store";
export const rules = [
  ["TICKET", "SC-07 repeated", 2, 1],
  ["MASS", "Scale drift · g", 6800, 5000],
  ["PHOTO", "Matching SHA-256", 2, 1],
  ["REJECTION", "Route rejection %", 24, 8],
  ["QR", "Expired challenges", 1, 0],
  ["GPS", "Seconds since ping", 320, 300],
  ["API", "Events/min", 130, 100],
  ["TENANT", "Blocked /orders probes", 3, 0],
] as const;
export function alarms() {
  return rules
    .map(([id, detail, v, l]) => ({
      id,
      detail,
      value:
        v +
        Number(
          !!read(
            (
              {
                PHOTO: "duplicate",
                QR: "invalidQR",
                GPS: "stale",
                API: "429",
              } as Record<string, string>
            )[id],
            null,
          ),
        ),
      limit: l,
    }))
    .filter((x) => x.value > x.limit);
}
export function stats() {
  const actions = rules.map(([id]) => read<string>("rule:" + id, ""));
  return [
    actions.filter((x) => x === "Confirm Anomaly").length,
    actions.filter((x) => x.startsWith("Overturn")).length,
  ];
}
