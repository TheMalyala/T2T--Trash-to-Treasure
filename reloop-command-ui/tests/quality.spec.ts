import { test, expect } from "@playwright/test";
import { randomUUID } from "node:crypto";
test("manual uncertainty recheck affects only dependent plans", async ({
  page,
  request,
}) => {
  const headers = {
    Authorization:
      "Bearer " +
      (
        await (
          await request.post("/api/demo", {
            data: { role: "buyer" },
            headers: { "Idempotency-Key": randomUUID() },
          })
        ).json()
      ).token,
  };
  const read = async (path: string) =>
    (await request.get("/api/" + path, { headers })).json();
  const items = (await read("market?view=mine")).items;
  const propose = async (code: string) =>
    (
      await (
        await request.post("/api/command", {
          data: {
            action: "propose",
            code,
            revision: items.find((d: { code: string }) => d.code === code)
              .revision,
          },
          headers: { ...headers, "Idempotency-Key": randomUUID() },
        })
      ).json()
    ).resource_id;
  const hdpe = await propose("P01"),
    wood = await propose("R1");
  await page.goto("/");
  await page.getByRole("button", { name: "Inspector" }).click();
  await page.getByText("Activity", { exact: true }).click();
  await page.getByText("Quality records").click();
  const row = page
    .locator(".record")
    .filter({ hasText: "C · HDPE · 250000 g" });
  await row.getByText("Record measurement").click();
  await row.getByLabel("Gross grams").fill("251000");
  await row.getByLabel("Tare grams").fill("1000");
  await row.getByLabel("Scale validity").check();
  for (const [v, u, state] of [
    ["460", "70", "Review"],
    ["410", "50", "Pass"],
  ]) {
    await row.getByLabel("Impurity (bp)").fill(v);
    await row.getByLabel("Uncertainty (bp)").fill(u);
    await row.getByText("Save reading").click();
    await expect(row).toContainText("Assessed A · " + state);
  }
  expect((await read("plan?code=" + hdpe)).changed).toEqual(["C"]);
  expect((await read("plan?code=" + wood)).state).toBe("Draft");
  await page.getByLabel("Demo role").selectOption("seller3");
  await expect(page.getByText("HDPE · Insufficient history")).toBeVisible();
});
