import { test, expect } from "@playwright/test";
import { randomUUID } from "node:crypto";
test("session receipt, duplicate, conflict, invalid and anonymous requests", async ({
  request,
}) => {
  expect((await request.get("/api/session")).status()).toBe(401);
  const headers = { "Idempotency-Key": randomUUID() };
  const send = (role: string) =>
    request.post("/api/demo", { data: { role }, headers });
  const a = await send("producer");
  expect(a.status()).toBe(200);
  const body = await a.json();
  expect(body).toMatchObject({
    revision: 1,
    status: "signed_in",
    next_action: "home",
  });
  expect(await (await send("producer")).json()).toEqual(body);
  expect((await send("buyer")).status()).toBe(409);
  expect(
    (await request.post("/api/demo", { data: { role: "buyer" } })).status(),
  ).toBe(422);
});
test("role switch persists on reload, mobile and desktop", async ({ page }) => {
  await page.setViewportSize({ width: 360, height: 800 });
  await page.goto("/");
  await page.getByRole("button", { name: "Buyer" }).click();
  await expect(page.getByText("Buyer workspace")).toBeVisible();
  await page.reload();
  await expect(page.getByText("Buyer workspace")).toBeVisible();
  await expect(page.getByText("Demo data", { exact: true })).toBeVisible();
  expect(await page.evaluate(() => document.documentElement.scrollWidth)).toBe(
    360,
  );
  await page.getByLabel("Demo role").selectOption("inspector");
  await page.setViewportSize({ width: 1366, height: 768 });
  await page.getByText("Operations dashboard").click();
  await expect(page.getByText("Material Overview")).toBeVisible();
  await page.getByRole("button", { name: "Pooling" }).click();
  await expect(page.getByText("Producer C · Partial Reject")).toBeVisible();
});
