const { chromium } = require("playwright");
(async () => {
  const b = await chromium.launch({ channel: "msedge" });
  try {
    const p = await b.newPage({ viewport: { width: 1366, height: 980 } });
    p.setDefaultTimeout(4000);
    p.on("pageerror", (e) => console.log(e.message));
    await p.goto("http://127.0.0.1:4278/");
    await p.getByText("Enter demo workspace").click();
    await p.waitForSelector(".tile");
    await p.waitForTimeout(900);
    await p.screenshot({ path: "desk.png" });
    await p.setViewportSize({ width: 360, height: 800 });
    await p.screenshot({ path: "mobile.png" });
    const click = (t) => p.getByText(t, { exact: true }).first().click();
    await p.locator(".bar a").last().click();
    await click("Approve reopening 20 kg gap");
    await click("Dispute line");
    await p.reload();
    await p.waitForSelector(".warn");
    console.log(
      await p
        .locator("main")
        .innerText()
        .then((x) => x.slice(0, 380)),
    );
    await p.locator(".account").click();
    await p.selectOption("select[name=role]", "Producer A");
    await click("Switch role");
    await p.waitForSelector(".panel");
    if ((await p.innerText("main")).includes("Producer B"))
      throw Error("scope");
    await p.goto("http://127.0.0.1:4278/explore");
    await p
      .getByText(/W3 · Miyapur/)
      .first()
      .click();
    console.log(await p.innerText("dialog[open]"));
    await p.keyboard.press("Escape");
    for (const [path, role] of Object.entries({
      "plans/boards": "Buyer",
      "trips/HYD-07": "Driver",
      scan: "Inspector",
      "lots/new": "Producer A",
      "requests/new": "Buyer",
      "circular-services": "Producer B",
      construction: "Driver",
      cases: "Resident",
      console: "Inspector",
      analytics: "Buyer",
      legal: "Resident",
    })) {
      await p.evaluate((r) => sessionStorage.setItem("t2tRole", r), role);
      await p.goto("http://127.0.0.1:4278/" + path);
      await p.waitForSelector(".panel");
      if (await p.evaluate(() => document.documentElement.scrollWidth > 360))
        throw Error("Overflow " + path);
      console.log(path, "OK");
    }
    const res = await p.request.get(
      "http://127.0.0.1:4278/pilot-policy?stream=Battery",
    );
    if ((await res.json()).status !== "Route to specialist")
      throw Error("policy");
  } finally {
    await b.close();
  }
})();
