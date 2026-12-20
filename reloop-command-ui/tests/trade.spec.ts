import { test, expect } from "@playwright/test";
import { randomUUID } from "node:crypto";
test("private terms, approval invalidation, sealed bids and final reservation", async ({
  request,
}) => {
  test.setTimeout(60000);
  async function actor(role: string) {
    const { token } = await (
      await request.post("/api/demo", {
        data: { role },
        headers: { "Idempotency-Key": randomUUID() },
      })
    ).json();
    const headers = { Authorization: "Bearer " + token };
    return {
      get: async (path: string, status = 200) => {
        const r = await request.get("/api/" + path, { headers });
        if (status) expect(r.status(), await r.text()).toBe(status);
        return r.json();
      },
      send: async (
        action: string,
        code: string,
        revision: number,
        more: object = {},
        status = 200,
        key = randomUUID(),
      ) => {
        const r = await request.post("/api/command", {
          data: { action, code, revision, ...more },
          headers: { ...headers, "Idempotency-Key": key },
        });
        if (status) expect(r.status(), await r.text()).toBe(status);
        if (!status) return { http: r.status(), ...(await r.json()) };
        return (await r.json()).resource_id;
      },
    };
  }
  const [buyer, a, b, c, other] = await Promise.all(
    ["buyer", "seller1", "seller2", "seller3", "buyer2"].map(actor),
  );
  const d = (await buyer.get("market?view=mine")).items.find(
    (i: { code: string }) => i.code === "P01",
  );
  const p = await buyer.send("propose", "P01", d.revision);
  await other.get("plan?code=" + p, 404);
  await a.send("counter", p, 1, { price: 620 });
  await buyer.send("approve", p, 2);
  await b.send("counter", p, 2, { price: 615 });
  expect((await buyer.get("plan?code=" + p)).terms.approvals).toEqual([]);
  await buyer.send("approve", p, 2, {}, 409);
  for (const seller of [a, b, c]) await seller.send("approve", p, 3);
  await buyer.send("reserve", p, 3, {}, 409);
  await buyer.send("approve", p, 3);
  await buyer.send("reserve", p, 3);
  await buyer.send("cancel", p, 4);
  const demand = await buyer.send("request", "", 0, {
    form: "HDPE",
    grams: 100000,
    grade: "A",
    area: "Madhapur",
  });
  const w = await buyer.send("open", demand, 1, { price: 800, seconds: 6 });
  await a.send("bid", w, 0, { price: 650, lot: "A" });
  await a.send("bid", w, 1, { price: 640, lot: "A" });
  await b.send("bid", w, 0, { price: 635, lot: "B" });
  const windowOf = async (u: typeof a) =>
    (await u.get("trade")).windows.find(
      (item: { code: string }) => item.code === w,
    );
  expect(
    (await windowOf(a)).bids.map((x: { price: number }) => x.price),
  ).toEqual([640]);
  expect((await windowOf(c)).bids).toEqual([]);
  expect((await windowOf(buyer)).bids).toEqual([]);
  await expect
    .poll(async () => (await windowOf(buyer)).closed, { timeout: 12000 })
    .toBe(true);
  const ranked = (await windowOf(buyer)).bids;
  expect(ranked.map((x: { lot: string }) => x.lot)).toEqual(["B", "A"]);
  expect((await windowOf(buyer)).bids).toEqual(ranked);
  await c.send("bid", w, 0, { price: 500, lot: "C" }, 409);
  const quote = await buyer.send("award", w, 1);
  await buyer.send("reserve", quote, 1, {}, 409);
  await b.send("approve", quote, 1);
  await buyer.send("approve", quote, 1);
  const retryKey = randomUUID();
  const [one, two] = await Promise.all([
    buyer.send("reserve", quote, 1, {}, 0, retryKey),
    buyer.send("reserve", quote, 1, {}, 0, retryKey),
  ]);
  try {
    expect(one).toEqual(two);
    expect(one.http).toBe(200);
    await buyer.send("cancel", quote, 2, {}, 409, retryKey);
  } finally {
    await buyer.send("cancel", quote, 2);
  }
});
test("a supplier counters and buyer sees both rates", async ({ page }) => {
  await page.goto("/");
  await page.getByRole("button", { name: "Buyer", exact: true }).click();
  await page.getByText("Activity", { exact: true }).click();
  await page
    .locator(".record")
    .filter({ hasText: "P01" })
    .getByRole("button", { name: "Build plan" })
    .click();
  await expect(page.getByText("HDPE · 500 kg")).toBeVisible();
  await page.getByLabel("Demo role").selectOption("seller1");
  await expect(page.getByText("Supplier A workspace")).toBeVisible();
  await page.getByLabel("Counteroffer in paise").fill("640");
  await page.getByText("Send counteroffer").click();
  await expect(page.getByText("Terms · Revision 2")).toBeVisible();
  await page.getByLabel("Demo role").selectOption("buyer");
  await expect(page.getByText("Buyer workspace")).toBeVisible();
  await expect(page.getByText("Previous ₹6")).toBeVisible();
  await expect(page.getByText("Proposed ₹6.4")).toBeVisible();
});
