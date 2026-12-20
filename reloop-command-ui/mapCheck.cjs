const { chromium } = require("playwright");
(async () => {
  const b = await chromium.launch({ channel: "msedge" });
  try {
    const p = await b.newPage({
      viewport: { width: 1320, height: 820 },
      deviceScaleFactor: 0.75,
    });
    p.on("pageerror", (e) => console.log(e.message));
    p.setDefaultTimeout(6500);
    await p.goto("http://127.0.0.1:4278/", { waitUntil: "domcontentloaded" });
    await p.getByText("Enter demo workspace").click();
    await p.waitForSelector(".hotspot");
    await p.waitForTimeout(2800);
    console.log(await p.innerText(".credit"));
    await p.screenshot({ path: "map.png" });
    await p.setViewportSize({ width: 360, height: 800 });
    await p.waitForTimeout(1400);
    await p.screenshot({ path: "narrow.png" });
    await p.locator(".hotspot").first().click();
    await p.getByText("Demand", { exact: true }).click();
    await p.locator(".hotspot").last().click();
    console.log(await p.innerText(".info"));
    await p.getByLabel("Zoom in").click();
    await p.setViewportSize({ width: 1280, height: 800 });
    await p.locator(".account").click();
    await p.waitForSelector(".wave");
    await p.waitForTimeout(500);
    await p.screenshot({ path: "wave.png" });
    const a = await p.locator(".wave").evaluate((c) => c.toDataURL());
    await p.waitForTimeout(300);
    console.log(
      "motion",
      a !== (await p.locator(".wave").evaluate((c) => c.toDataURL())),
    );
  } finally {
    await b.close();
  }
})();
