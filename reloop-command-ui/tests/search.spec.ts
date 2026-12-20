import { test, expect } from "@playwright/test";
test("buyer sees eligible boards and distance exclusion on mobile", async ({
  page,
}) => {
  await page.setViewportSize({ width: 360, height: 800 });
  await page.goto("/");
  await page.getByRole("button", { name: "Buyer" }).click();
  await page.getByText("Find materials near me").click();
  await expect(
    page.getByText("200 kg matched", { exact: false }),
  ).toBeVisible();
  const row = page.locator(".record").filter({ hasText: "W3" });
  await expect(row).toContainText("11.4 km");
  await expect(row).toContainText("RADIUS_EXCEEDED");
  await page.getByRole("button", { name: "Requests" }).click();
  await expect(page.getByText("R1 · Wood boards")).toBeVisible();
  await page.getByRole("button", { name: "Map", exact: true }).click();
  await expect(page.getByText(/Sparse map cells/)).toBeVisible();
});
