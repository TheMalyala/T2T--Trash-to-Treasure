const { chromium } = require("playwright"),
  assert = require("node:assert/strict");
(async () => {
  const b = await chromium.launch({ channel: "msedge" });
  try {
    const p = await b.newPage({ viewport: { width: 360, height: 820 } });
    p.setDefaultTimeout(5500);
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    const click = (name) =>
      p.getByRole("button", { name, exact: true }).first().click();
    const width = async () =>
      assert.equal(
        await p.evaluate(() => document.documentElement.scrollWidth),
        360,
      );
    await p.goto("http://127.0.0.1:4281/market");
    await click("Enter demo workspace");
    await p.waitForSelector(".product");
    await width();
    await p.screenshot({ path: "mobileMarket.png" });
    await p.locator(".saveItem").first().click();
    await click("Saved");
    assert.equal(await p.locator(".product").count(), 1);
    await p.locator(".product").first().click();
    await click("Reserve purchase");
    await width();
    for (const [role, action] of [
      ["Driver", "Confirm pickup"],
      ["Inspector", "Request review"],
      ["Administrator", "Recheck"],
      ["Inspector", "Confirm receipt"],
      ["Finance", "Save evidence"],
    ]) {
      await p.locator(".journey button").filter({ hasText: role }).click();
      await p.fill(".journey input", role + "-test");
      await click(action);
      console.log(action);
    }
    await p.reload();
    await p.getByText("Current stage · Evidence ledger").waitFor();
    for (const [lang, label] of [
      ["te", "ఆధారాల చిట్టా"],
      ["hi", "प्रमाण बहीखाता"],
    ]) {
      await p.selectOption(".language", lang);
      await p
        .locator(".phaseLine [aria-current]")
        .filter({ hasText: label })
        .waitFor();
      await width();
    }
    await p.setViewportSize({ width: 1320, height: 850 });
    await p.screenshot({ path: "evidence.png" });
    assert.deepEqual(errors, []);
    console.log("verified stages and languages");
  } finally {
    await b.close();
  }
})();
