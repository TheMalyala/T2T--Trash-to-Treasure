const { chromium } = require("playwright"),
  assert = require("node:assert/strict");
(async () => {
  const b = await chromium.launch({ channel: "msedge" });
  try {
    const p = await b.newPage({
      viewport: { width: 1280, height: 850 },
      deviceScaleFactor: 0.7,
    });
    p.setDefaultTimeout(5500);
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    const url = "http://127.0.0.1:4281";
    const click = (t) =>
      p.getByRole("button", { name: t, exact: true }).first().click();
    const visible = (t) => p.getByText(t).first().waitFor();
    const tool = async (path) => {
      await p.locator('.rail a[href="/' + path + '"]').click();
      await p.waitForURL(url + "/" + path);
    };
    const switchTo = async (name) => {
      await p.locator(".account").click();
      await p.selectOption("select[name=role]", name);
      await click("Switch role");
    };
    await p.goto(url);
    await p.waitForSelector(".gate");
    assert.equal(await p.locator(".tile,.rail").count(), 0);
    await p.screenshot({ path: "t2t-login.png" });
    await p.fill("[name=email]", "buyer@t2t.test");
    await p.fill("[name=password]", "bad");
    await click("Sign in");
    await p.waitForSelector("[role=alert]");
    await p.fill("[name=password]", "pilot");
    await click("Sign in");
    await p.waitForSelector(".tile");
    assert.equal(await p.locator(".tile").count(), 12);
    console.log("login OK");
    await click("Focus navigation");
    await p.waitForSelector(".mobileRail[open]");
    await p.keyboard.press("Escape");
    await p.fill("[aria-label='Describe waste']", "lithium battery");
    await click("Sort");
    await visible("Route to specialist");
    await p.fill("[aria-label='Describe waste']", "clean cardboard boxes");
    await click("Sort");
    await p.getByText("Review & list", { exact: false }).click();
    await click("Continue as Producer A");
    const fill = async (values) => {
      for (const [i, v] of values.entries()) {
        const el = p.locator("main form input,main form select").nth(i);
        if ((await el.evaluate((e) => e.tagName)) === "SELECT")
          await el.selectOption({ index: 1 });
        else await el.fill(v);
      }
    };
    await fill(["", "", "", "8", "150", ""]);
    await click("Check & submit lot");
    await p.waitForSelector(".product");
    await visible("150 kg");
    console.log("lot OK");
    await tool("requests/new");
    await click("Continue as Buyer");
    await fill([
      "",
      "",
      "",
      "A1",
      "90",
      "120",
      "",
      "10",
      "8",
      "2030-10-15T14:45",
    ]);
    await click("Submit request");
    await p.waitForSelector(".product");
    await p.locator(".product").nth(1).click();
    await click("Reserve purchase");
    await tool("ledger");
    await visible("Purchase reserved");
    await p.reload();
    await visible("Purchase reserved");
    console.log("request OK");
    await tool("plans/boards");
    await click("Propose revision");
    await click("Approve v2");
    for (const r of ["Producer A", "Producer B"]) {
      await switchTo(r);
      await click("Approve v2");
    }
    await switchTo("Buyer");
    await click("Reserve both lots");
    await visible("W1 + W2 reserved");
    console.log("reservation OK");
    await tool("orders/hdpe");
    await click("Dispute line");
    await click("Approve reopening 20 kg gap");
    await switchTo("Inspector");
    await click("Confirm scale ticket & release");
    await visible("Resolved");
    console.log("order OK");
    await tool("trips/HYD-07");
    await click("HYD-08 · HDPE");
    await click("Open trip");
    await visible("HYD-08 · Dispatch");
    await click("HYD-07 · Boards");
    await click("Open trip");
    await click("Simulate 320s");
    await visible("Stale GPS");
    await click("Simulate 32s");
    for (const r of ["Inspector", "Driver"]) {
      if (r === "Driver") {
        await tool("scan");
        await switchTo(r);
      }
      const code = (
        await p.locator("img[alt^=Handover]").getAttribute("alt")
      ).slice(-6);
      await p.getByLabel(/Manual code/).fill(code);
      await click("Sign as " + r);
    }
    await visible("Trip completed");
    console.log("handover OK");
    await tool("circular-services");
    await click("Continue as Producer A");
    await click("Repair");
    await fill(["S1", "good", "2030-01-01", "2029-01-01", "Owner"]);
    await click("Save asset");
    await visible("Recorded");
    await tool("construction");
    await fill(["50", "3", "", "", "2"]);
    await click("Check intake");
    await visible("Intake passed");
    await tool("analytics");
    await click("Appeal rating");
    await visible("Appeal submitted");
    await tool("console");
    await click("Continue as Inspector");
    await click("410 ± 50 bp");
    await visible("Pass");
    await tool("cases");
    await click("Continue as Resident");
    await fill(["", "West", "Waste"]);
    await click("Report privately");
    await visible("GHMC-1001");
    await switchTo("Case desk");
    await p.locator("summary").first().click();
    await click("Verify closure");
    await visible("Closure verified");
    console.log("services, bulk, analytics, quality, cases OK");
    await tool("explore");
    await click("Demand Zones");
    await visible("D1 · Begumpet");
    await p.locator(".account").click();
    await click("Sign out");
    await p.goto(url + "/explore");
    await p.waitForURL(url + "/login");
    await p.setViewportSize({ width: 360, height: 800 });
    assert.equal(
      await p.evaluate(() => document.documentElement.scrollWidth),
      360,
    );
    await click("Enter demo workspace");
    await p.waitForURL(url + "/explore");
    assert.deepEqual(errors, []);
    console.log("sign-out, deep link, 360px OK");
  } finally {
    await b.close();
  }
})();
