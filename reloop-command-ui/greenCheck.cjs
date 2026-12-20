const { chromium } = require("playwright"),
  assert = require("node:assert/strict");
(async () => {
  const b = await chromium.launch({ channel: "msedge" });
  try {
    const p = await b.newPage({
      viewport: { width: 1350, height: 950 },
      deviceScaleFactor: 0.65,
    });
    p.setDefaultTimeout(6000);
    const url = "http://127.0.0.1:4280";
    await p.goto(url);
    await p.selectOption("select", "Driver");
    await p.getByText("Enter demo workspace").click();
    await p.waitForTimeout(1800);
    await p.screenshot({ path: "green.png" });
    await p.locator(".chain button").last().click();
    await p.locator('.rail a[href^="/trips"]').click();
    await p.getByText(/Record arrival/).click();
    await p.locator('.rail a[href="/ledger"]').click();
    await p.getByText(/Zone arrival/).click();
    await p.getByText(/HYD-08 · H1/).waitFor();
    await p.locator('.rail a[href="/market"]').click();
    await p.waitForSelector(".product");
    await p.screenshot({ path: "store.png" });
    for (const path of ["/", "/market", "/ledger", "/explore"]) {
      await p.setViewportSize({ width: 360, height: 800 });
      await p.goto(url + path, { waitUntil: "domcontentloaded" });
      await p.waitForSelector("main");
      await p.waitForTimeout(650);
      console.log(
        path,
        await p.evaluate(() => document.documentElement.scrollWidth),
      );
      assert.equal(
        await p.evaluate(() => document.documentElement.scrollWidth),
        360,
      );
    }
  } finally {
    await b.close();
  }
})();
