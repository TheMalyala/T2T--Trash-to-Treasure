import { test, expect } from "@playwright/test";
import { randomUUID } from "node:crypto";
test("boards, restricted intake, scoped records and independent review", async ({
  request,
}) => {
  async function actor(role: string) {
    const { token } = await (
      await request.post("/api/demo", {
        data: { role },
        headers: { "Idempotency-Key": randomUUID() },
      })
    ).json();
    const headers = { Authorization: "Bearer " + token };
    return {
      read: async (q: string) => request.get("/api/market?" + q, { headers }),
      submit: (data: object) =>
        request.post("/api/command", {
          headers: { ...headers, "Idempotency-Key": randomUUID() },
          data,
        }),
    };
  }
  const producer = await actor("producer"),
    buyer = await actor("buyer"),
    inspector = await actor("inspector");
  const { items, cells } = await (
    await buyer.read("form=Wood%20boards")
  ).json();
  expect(items.slice(0, 3)).toMatchObject([
    { code: "W1", grams: 120000, metres: 4200, reason: "MATCH" },
    { code: "W2", grams: 80000, metres: 8700, reason: "MATCH" },
    { code: "W3", metres: 11400, reason: "RADIUS_EXCEEDED" },
  ]);
  expect(cells).toEqual({});
  const listing = {
    action: "offer",
    area: "Madhapur",
    grade: "B",
    form: "HDPE",
    grams: 10000,
  };
  for (const form of [
    "Unknown",
    "Battery",
    "Biomedical",
    "Hazardous",
    "E-waste",
    "Dump",
    "Other",
  ])
    expect((await producer.submit({ ...listing, form })).status()).toBe(422);
  const created = await producer.submit(listing);
  expect(created.status()).toBe(200);
  const code = (await created.json()).resource_id;
  expect(await (await buyer.read("view=mine")).text()).not.toContain(code);
  expect(await (await buyer.read("direction=offer")).text()).not.toContain(
    code,
  );
  expect((await buyer.read("view=review")).status()).toBe(404);
  const review = { action: "review", code, revision: 1, approve: true };
  expect((await producer.submit(review)).status()).toBe(404);
  expect((await inspector.submit(review)).status()).toBe(422);
  const measurement = {
    action: "assess",
    code,
    revision: 1,
    grade: "B",
    gross: 11000,
    tare: 1000,
    estimate: 400,
    uncertainty: 50,
    scaleValid: true,
  };
  expect((await inspector.submit(measurement)).status()).toBe(200);
  expect((await inspector.submit(review)).status()).toBe(409);
  expect(await (await buyer.read("direction=offer")).text()).toContain(code);
});
