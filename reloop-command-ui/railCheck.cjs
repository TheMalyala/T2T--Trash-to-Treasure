const { chromium } = require("playwright");
(async () => {
  const b = await chromium.launch({ channel: "msedge" });
  try {
    const p = await b.newPage({
      viewport: { width: 1360, height: 900 },
      deviceScaleFactor: 0.72,
    });
    p.on("pageerror", (e) => console.log(e.message));
    p.setDefaultTimeout(5000);
    await p.goto("http://127.0.0.1:4278/", { waitUntil: "domcontentloaded" });
    await p.getByText("Enter demo workspace").click();
    await p.waitForSelector(".hotspot");
    await p.waitForTimeout(1900);
    const shot = async (name) => {
      await p.waitForTimeout(250);
      await p.screenshot({ path: name + ".png" });
    };
    await shot("glass");
    await p.evaluate(() => scrollTo(0, 690));
    await shot("tools");
    await p.locator(".compactMenu").click();
    await p.locator(".compact .active").waitFor();
    await p.locator(".compactMenu").click();
    await p.setViewportSize({ width: 360, height: 800 });
    await p.evaluate(() => scrollTo(0, 0));
    await shot("phone");
    await p.locator(".openMenu").click();
    await p.locator(".mobileRail a[href='/scan']").click();
    await p.waitForSelector(".wave");
    console.log(
      await p.evaluate(() => [
        location.pathname,
        document.documentElement.scrollWidth,
        !!document.querySelector("dialog[open]"),
      ]),
    );
  } finally {
    await b.close();
  }
})();
