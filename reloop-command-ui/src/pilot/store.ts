import type { AuditEvent } from "./types";
export function read<T>(key: string, fallback: T): T {
  try {
    return (
      JSON.parse(localStorage.getItem("t2t:v1:" + key) ?? "null") ?? fallback
    );
  } catch {
    return fallback;
  }
}
export function write(key: string, value: unknown) {
  try {
    localStorage.setItem("t2t:v1:" + key, JSON.stringify(value));
    return true;
  } catch {
    return false;
  }
}
export function append(rows: AuditEvent[], event: AuditEvent) {
  const old = rows.find((r) => r.key === event.key);
  if (old) {
    if (
      old.actor !== event.actor ||
      old.payload !== event.payload ||
      old.action !== event.action
    )
      throw Error("409 Conflict");
    return rows;
  }
  return [...rows, { ...event, revision: rows.length + 1 }];
}
export function audit(
  actor: string,
  action: string,
  data: unknown,
  key: string = crypto.randomUUID(),
) {
  const rows = read<AuditEvent[]>("audit", []),
    at = Date.now();
  let next: AuditEvent[];
  try {
    next = append(rows, {
      actor,
      action,
      payload: JSON.stringify(data),
      at,
      key,
      correlation_id: key,
      revision: 0,
    });
  } catch {
    write("409", read("409", 0) + 1);
    alert("409 Conflict · different request for the same key");
    return false;
  }
  if (rows.filter((e) => e.actor === actor && at - e.at < 10000).length >= 30) {
    write("429", read("429", 0) + 1);
    alert("429 · pause before retrying");
    return false;
  }
  if (next === rows) return false;
  if (!write("audit", next)) {
    alert("Storage unavailable");
    return false;
  }
  return true;
}
