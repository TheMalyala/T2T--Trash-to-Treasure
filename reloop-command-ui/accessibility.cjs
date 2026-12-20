const { chromium } = require("playwright");
const { AxeBuilder } = require("@axe-core/playwright");
(async () => {
  const { preview } = await import("vite");
  const server = await preview({
    preview: { host: "127.0.0.1", port: 4277, strictPort: true },
  });
  let browser;
  try {
    browser = await chromium.launch({ channel: "msedge" });
    const context = await browser.newContext();
    const page = await context.newPage();
    await page.route("https://**/*", (r) =>
      r.fulfill({
        status: 200,
        contentType: "image/png",
        body: Buffer.from(
          "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=",
          "base64",
        ),
      }),
    );
    const checks = [
      ["Buyer", "/"],
      ["Buyer", "/orders/hdpe"],
      ["Buyer", "/plans/boards"],
      ["Buyer", "/requests/new"],
      ["Buyer", "/explore"],
      ["Buyer", "/analytics"],
      ["Administrator", "/console"],
      ["Administrator", "/console?tab=Live%20Nodes"],
      ["Administrator", "/console?tab=Alarms%20%26%20Rules"],
      ["Administrator", "/ledger"],
      ["Case desk", "/cases"],
      ["Buyer", "/legal"],
    ];
    for (const [role, path] of checks) {
      await page.goto("http://127.0.0.1:4277/login");
      await page.evaluate((r) => sessionStorage.setItem("t2tRole", r), role);
      await page.goto("http://127.0.0.1:4277" + path);
      await page.waitForSelector("main");
      await page.waitForTimeout(400);
      const { violations } = await new AxeBuilder({ page })
        .withTags(["wcag2a", "wcag2aa", "wcag21a", "wcag21aa"])
        .analyze();
      console.log(
        role,
        path,
        JSON.stringify(
          violations.map((v) => [
            v.id,
            v.nodes.length,
            v.nodes[0].target,
            v.nodes[0].failureSummary,
          ]),
        ),
      );
      if (violations.length) process.exitCode = 1;
    }
  } finally {
    await browser?.close();
    server.httpServer.close();
  }
})().catch((err) => {
  console.error(err);
  process.exitCode = 1;
});
