import { test, expect } from "@playwright/test";
test("private 500 kg quote, hold and cancellation", async ({ page }) => {
  await page.goto("/");
  await page.getByRole("button", { name: "Buyer", exact: true }).click();
  await page.getByText("Activity", { exact: true }).click();
  await page
    .locator(".record")
    .filter({ hasText: "P01" })
    .getByRole("button")
    .click();
  await expect(page.getByText("HDPE · 500 kg")).toBeVisible();
  await page.getByText("Confirm reservation").click();
  await expect(page.getByText(/Held · Grade/)).toBeVisible();
  await page.getByText("Cancel reservation").click();
  await expect(page.getByText(/Cancelled · Grade/)).toBeVisible();
});
