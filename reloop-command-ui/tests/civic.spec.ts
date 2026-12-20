import { test, expect } from "@playwright/test";
import { execFileSync } from "node:child_process";
import { randomUUID } from "node:crypto";
function sql(statement: string) {
  return execFileSync(
    "docker",
    [
      "compose",
      "-f",
      "../infra/compose.yaml",
      "exec",
      "-T",
      "test",
      "psql",
      "-Atq",
      "-v",
      "ON_ERROR_STOP=1",
      "-U",
      "postgres",
      "-d",
      "t2t_test",
      "-c",
      statement,
    ],
    { encoding: "utf8" },
  ).trim();
}
test("report-only incidents, specialist isolation, privacy, caps and reversals", async ({
  page,
  request,
}) => {
  test.setTimeout(60000);
  expect(sql("select current_database()")).toBe("t2t_test");
  sql(
    "UPDATE t2t_points SET created=now()-interval '9 days' WHERE person LIKE 'demo-resident%'; UPDATE t2t_incident SET opened=now()-interval '9 days',updated=now()-interval '9 days'",
  );
  const inventory = sql("select count(*) from t2t_listing");
  async function actor(role: string) {
    const { token } = await (
      await request.post("/api/demo", {
        data: { role },
        headers: { "Idempotency-Key": randomUUID() },
      })
    ).json();
    const headers = { Authorization: "Bearer " + token };
    return {
      view: async () => (await request.get("/api/civic", { headers })).json(),
      send: async (
        action: string,
        code: string,
        revision: number,
        more: object = {},
        status = 200,
      ) => {
        const r = await request.post("/api/command", {
          data: { action, code, revision, ...more },
          headers: { ...headers, "Idempotency-Key": randomUUID() },
        });
        if (status)
          expect(r.status(), action + " " + (await r.text())).toBe(status);
        return (await r.json()).resource_id ?? r.status();
      },
    };
  }
  const [a, b, c, desk, buyer] = await Promise.all(
    ["resident", "resident2", "resident3", "caseDesk", "buyer"].map(actor),
  );
  const base = (await a.view()).points;
  const report = (user: typeof a, category: string, area = "Madhapur") =>
    user.send("report", "", 0, { area, category, attest: true });
  const id = await report(a, "Reuse hotspot");
  expect(await report(b, "Reuse hotspot")).toBe(id);
  expect((await a.view()).points).toBe(base);
  await desk.send("verify", id, 1, { route: "Authorised collector" });
  expect((await buyer.view()).cells).toHaveLength(0);
  expect(await report(c, "Reuse hotspot")).toBe(id);
  expect((await buyer.view()).cells).toHaveLength(1);
  expect((await buyer.view()).cases).toHaveLength(0);
  expect((await a.view()).points).toBe(base + 10);
  await desk.send("send", id, 2);
  await desk.send("follow", id, 3);
  await desk.send("ack", id, 4, { evidence: "mock-123" });
  await desk.send("close", id, 5, { evidence: "closure-123" });
  await a.send("confirmClosure", id, 6);
  await desk.send("reopenCase", id, 7);
  expect((await a.view()).points).toBe(base + 10);
  await desk.send("overturn", id, 8);
  expect((await a.view()).points).toBe(base);
  const restricted = await report(a, "Battery");
  await desk.send("verify", restricted, 1, { route: "Authorised collector" });
  expect(
    (await a.view()).cases.find((i: { code: string }) => i.code === restricted)
      .route,
  ).toBe("Specialist");
  expect((await a.view()).points).toBe(base);
  const ids = await Promise.all(
    ["Gachibowli", "Madhapur", "Kondapur", "Kukatpally"].map((area) =>
      report(a, "Dumping", area),
    ),
  );
  await Promise.all(
    ids.flatMap((code) =>
      [1, 2].map(() => desk.send("verify", code, 1, {}, 0)),
    ),
  );
  expect((await a.view()).points).toBe(base + 5);
  expect(sql("select count(*) from t2t_listing")).toBe(inventory);
  await page.goto("/");
  await page.getByRole("button", { name: "Resident", exact: true }).click();
  await page.getByText("Hotspot Scout").click();
  await expect(page.getByText(/Do not touch, sort or collect/)).toBeVisible();
  await page.getByText("Profile", { exact: true }).click();
  await expect(page.getByText(/Community points/)).toBeVisible();
});
