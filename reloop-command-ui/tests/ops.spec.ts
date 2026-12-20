import { test, expect } from "@playwright/test";
import AxeBuilder from "@axe-core/playwright";
import { randomUUID } from "node:crypto";

test("ops console, metrics, scoped audit export, launch gates and accessibility", async ({
  page,
  request,
}) => {
  test.setTimeout(60000);

  async function session(role: string) {
    const res = await request.post("/api/demo", {
      data: { role },
      headers: { "Idempotency-Key": randomUUID() },
    });
    expect(res.status()).toBe(200);
    const { token } = await res.json();
    return { Authorization: "Bearer " + token };
  }

  const admin = await session("admin");
  const buyer = await session("buyer");
  const resident = await session("resident");

  // Authorization negative checks
  expect((await request.get("/api/ops", { headers: buyer })).status()).toBe(404);
  expect((await request.get("/api/ops", { headers: resident })).status()).toBe(
    404,
  );
  expect(
    (await request.get("/api/export?scope=events&format=json", { headers: buyer })).status(),
  ).toBe(404);
  expect(
    (await request.get("/api/export?scope=ledger&format=csv", { headers: resident })).status(),
  ).toBe(404);
  expect(
    (await request.get("/api/export?scope=ledger&format=xml", { headers: admin })).status(),
  ).toBe(422);

  // Admin ops + reconciliation + launch gates
  const opsRes = await request.get("/api/ops", { headers: admin });
  expect(opsRes.status()).toBe(200);
  const ops = await opsRes.json();
  expect(ops.liveMode).toBe("blocked");
  expect(ops.reconciliation.checks.length).toBeGreaterThanOrEqual(5);

  const launchRes = await request.get("/api/launch", { headers: buyer });
  expect(launchRes.status()).toBe(200);
  const launch = await launchRes.json();
  expect(launch.liveMode).toBe("blocked");
  expect(
    launch.gates.filter((g: { status: string }) => g.status === "LOCKED").length,
  ).toBe(5);

  // Scoped CSV export succeeds and sets nosniff / attachment
  const csvRes = await request.get("/api/export?scope=events&format=csv", {
    headers: admin,
  });
  expect(csvRes.status()).toBe(200);
  expect(csvRes.headers()["x-content-type-options"]).toBe("nosniff");
  expect(csvRes.headers()["content-disposition"]).toContain("attachment");

  // Metrics dictionary check
  const metricsRes = await request.get("/api/metrics", { headers: buyer });
  expect(metricsRes.status()).toBe(200);
  const metrics = await metricsRes.json();
  expect(metrics.dictionary.length).toBe(6);

  // UI + axe-core accessibility check at desktop and 360px mobile
  await page.setViewportSize({ width: 1280, height: 800 });
  await page.goto("/");
  await page.getByRole("button", { name: "Admin", exact: true }).click();
  await expect(page.getByText("Operator console")).toBeVisible();
  await expect(page.getByText("exchange_manifest.json")).toBeVisible();
  await expect(page.getByText("Every kilogram accounted for")).toBeVisible();
  let axe = await new AxeBuilder({ page }).analyze();
  expect(axe.violations, JSON.stringify(axe.violations, null, 2)).toEqual([]);

  await page.getByRole("link", { name: /Operator console/ }).click();
  await expect(page.getByText(/Reconciliation status:/)).toBeVisible();
  axe = await new AxeBuilder({ page }).analyze();
  expect(axe.violations, JSON.stringify(axe.violations, null, 2)).toEqual([]);

  await page.setViewportSize({ width: 360, height: 740 });
  await page.getByRole("link", { name: /Metrics/ }).first().click();
  await expect(page.getByText("Metric dictionary")).toBeVisible();
  axe = await new AxeBuilder({ page }).analyze();
  expect(axe.violations, JSON.stringify(axe.violations, null, 2)).toEqual([]);

  await page.getByRole("link", { name: /Launch gates/ }).first().click();
  await expect(page.getByText("Launch review")).toBeVisible();
  axe = await new AxeBuilder({ page }).analyze();
  expect(axe.violations, JSON.stringify(axe.violations, null, 2)).toEqual([]);
});
