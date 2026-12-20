import { test, expect } from "@playwright/test";
import { randomUUID } from "node:crypto";
import { execFileSync } from "node:child_process";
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
test("handover, stale GPS, single use, partial receipt and separate evidence", async ({
  page,
  request,
}) => {
  test.setTimeout(90000);
  expect(sql("SELECT current_database()")).toBe("t2t_test");
  const suffix = randomUUID(),
    d = "D" + suffix;
  const lots = ["A", "B", "C"].map((c) => c + suffix);
  sql(`INSERT INTO t2t_listing(code,owner,direction,form,grams,grade,area,state,reason,policy,"validUntil",revision) VALUES
 ('${lots[0]}','delivery-a','offer','HDPE',100000,'B','Madhapur','Eligible','REVIEWED','pilot-1','2026-12-26',1),
 ('${lots[1]}','delivery-b','offer','HDPE',150000,'B','Madhapur','Eligible','REVIEWED','pilot-1','2026-12-26',1),
 ('${lots[2]}','delivery-c','offer','HDPE',250000,'B','Madhapur','Eligible','REVIEWED','pilot-1','2026-12-26',1),
 ('${d}','org-buyer','request','HDPE',500000,'B','Madhapur','Eligible','REQUESTED','pilot-1','2026-12-26',1)`);
  async function actor(role: string) {
    const { token } = await (
      await request.post("/api/demo", {
        data: { role },
        headers: { "Idempotency-Key": randomUUID() },
      })
    ).json();
    const headers = { Authorization: "Bearer " + token };
    return {
      trip: async () =>
        (await (await request.get("/api/trips", { headers })).json()).trips[0],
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
        expect(r.status(), action + " " + (await r.text())).toBe(status);
        return (await r.json()).resource_id;
      },
    };
  }
  const [buyer, driver, receiver] = await Promise.all(
    ["buyer", "driver", "inspector"].map(actor),
  );
  const p = await buyer.send("propose", d, 1);
  await buyer.send("reserve", p, 1);
  await buyer.send("dispatch", p, 2);
  const ticket = { attest: true, grams: 500000 };
  await driver.send("pickup", p, 1, ticket);
  await driver.send("gps", p, 2, { age: 361 });
  const trip = await driver.trip();
  expect(trip.gps).toBe("Stale");
  expect(trip.eta).toBeUndefined();
  expect(trip.custodian).toBe("Pilot driver");
  expect((await receiver.trip()).challenge).toBeUndefined();
  const attest = { ...ticket, challenge: trip.challenge };
  await receiver.send("handover", p, 3, attest);
  await receiver.send("handover", p, 4, attest, 409);
  const readings = lots.map((lot, i) => ({
    lot,
    weight: [100000, 150000, 250000][i],
    accepted: [100000, 150000, 230000][i],
    grade: "B",
  }));
  await receiver.send("receive", p, 4, { scaleValid: true, readings });
  await receiver.send("proof", p, 5, {
    output: 405000,
    residue: 45000,
    evidence: "demo-facility-" + suffix,
  });
  const balance = await buyer.trip();
  expect(balance).toMatchObject({
    accepted: 480000,
    pending: 20000,
    payable: 288000,
    fill: 9600,
    coverage: 9375,
    yield: 9000,
    output: 405000,
    residue: 45000,
    unproven: 30000,
  });
  expect(balance.details.map((l: { payable: number }) => l.payable)).toEqual([
    60000, 90000, 138000,
  ]);
  expect(
    sql(
      `SELECT sum(amount) FROM t2t_ledger WHERE plan='${p}' AND account IN ('verified_output','residue','awaiting_proof','rejected_at_receiver')`,
    ),
  ).toBe("500000");
  await page.goto("/");
  await page.getByRole("button", { name: "Buyer", exact: true }).click();
  await page.getByText("Activity", { exact: true }).click();
  await page.getByText("Trips and receipts").click();
  await page.reload();
  await expect(page.locator(".trip").first()).toContainText("₹2,880");
  await buyer.send("reopen", p, 6);
  await buyer.send("reopen", p, 7, {}, 409);
  expect((await buyer.trip()).pending).toBe(0);
});
