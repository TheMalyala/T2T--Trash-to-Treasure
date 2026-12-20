const { chromium } = require("playwright"),
  assert = require("node:assert/strict");
(async () => {
  const { preview } = await import("vite");
  const server = await preview({
    preview: { host: "127.0.0.1", port: 4276, strictPort: true },
  });
  let b;
  try {
    b = await chromium.launch({ channel: "msedge" });
    const p = await b.newPage({ viewport: { width: 360, height: 800 } });
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    p.on("console", (m) => {
      if (m.type() === "error") errors.push(m.text().slice(0, 140));
    });
    await p.route("https://**/*", (r) =>
      r.fulfill({
        status: 200,
        contentType: "image/png",
        body: Buffer.from(
          "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=",
          "base64",
        ),
      }),
    );
    const base = "http://127.0.0.1:4276";
    await p.goto(base + "/login");
    await p.waitForSelector("select[name=role]");
    const roles = await p
      .locator("select[name=role] option")
      .evaluateAll((ns) => ns.map((n) => n.value));
    let count = 0;
    for (const role of roles) {
      await p.evaluate((r) => sessionStorage.setItem("t2tRole", r), role);
      for (const path of [
        "/",
        "/login",
        "/explore",
        "/scan",
        "/lots/new",
        "/requests/new",
        "/plans/boards",
        "/trips/HYD-07",
        "/orders",
        "/orders/hdpe",
        "/circular-services",
        "/construction",
        "/console",
        "/ledger",
        "/analytics",
        "/cases",
        "/legal",
      ]) {
        await p.goto(base + path, { waitUntil: "domcontentloaded" });
        await p.waitForFunction(
          () =>
            document.querySelector("main") &&
            !document.body.innerText.includes("Loading"),
          null,
          { timeout: 7000 },
        );
        if (path === "/explore") await p.waitForTimeout(500);
        const text = await p.locator("body").innerText();
        assert(!text.includes("404 ·"), role + path);
        if (role === "Buyer" && path === "/orders/hdpe")
          for (const x of ["₹2,880", "₹3,480", "₹7.25", "93.75%"])
            assert(text.includes(x), text);
        if (role === "Buyer" && path === "/plans/boards")
          assert(text.includes("EXCEEDS_RADIUS"));
        if (
          await p.evaluate(
            () => document.documentElement.scrollWidth > innerWidth + 1,
          )
        )
          errors.push("overflow " + role + path);
        if (role === "Buyer" && path === "/") {
          await p.waitForTimeout(500);
          assert.equal(await p.locator("dialog:visible").count(), 0);
          await p.screenshot({ path: "../.tools/mobile.png" });
          await p.setViewportSize({ width: 1360, height: 900 });
          await p.waitForTimeout(500);
          await p.screenshot({ path: "../.tools/desktop.png" });
          await p.setViewportSize({ width: 360, height: 800 });
        }
        count++;
      }
      console.log(role, count);
    }

    const visit = async (role, path) => {
      await p.evaluate((r) => sessionStorage.setItem("t2tRole", r), role);
      await p.goto(base + path);
      await p.waitForSelector("main");
    };
    const click = async (name) =>
      p
        .getByRole("button", { name, exact: true })
        .first()
        .click({ timeout: 5000 });
    for (const role of ["Buyer", "Producer A", "Producer B"]) {
      await visit(role, "/plans/boards");
      await click("Approve v1");
    }
    await visit("Buyer", "/plans/boards");
    await click("Simulate W2 stock loss");
    assert(
      await p
        .getByRole("button", { name: "Accept & Reserve Pool" })
        .isDisabled(),
    );
    await click("Restore W2");
    await click("Accept & Reserve Pool");
    await p.getByText(/W1 .* W2 reserved/).waitFor({ timeout: 5000 });
    await visit("Buyer", "/orders/hdpe");
    await click("Approve reopening 20 kg gap");
    await visit("Buyer", "/requests/new");
    await click("Load approved HDPE replacement · 20 kg");
    await visit("Producer A", "/ledger");
    const [file] = await Promise.all([
      p.waitForEvent("download"),
      click("Export Audit Pack · JSON"),
    ]);
    const pack = JSON.parse(
      require("fs").readFileSync(await file.path(), "utf8"),
    );
    assert.deepEqual(
      pack.rows.map((r) => r.party),
      ["Producer A"],
    );
    await visit("Administrator", "/console?tab=Live%20Nodes");
    await p.getByPlaceholder("Operator reason").fill("pilot review");
    await click("Frozen Pending Review");
    await visit("Buyer", "/plans/boards");
    await p.getByRole("alert").waitFor({ timeout: 5000 });
    await click("Reset Demo Data");
    await click("Confirm reset");
    await p.waitForURL(base + "/");
    assert.equal(
      await p.evaluate(() => localStorage.getItem("t2t:v1:boards")),
      null,
    );
    console.log(
      "Reservation, stale stock, replacement, scoped export, freeze and reset passed",
    );
    p.setDefaultTimeout(6000);
    for (const role of ["Driver", "Inspector"]) {
      await visit(role, "/scan");
      const code = (await p.getByText(/Manual code/).innerText())
        .split("·")
        .pop()
        .trim();
      await p.getByLabel(/Manual code/).fill(code);
      await click("Sign as " + role);
    }
    await p.getByText(/tracking access revoked/).waitFor();
    await visit("Inspector", "/orders/hdpe");
    await click("Raise Quality Dispute");
    const buffer = await p.screenshot();
    await p
      .locator("dialog[open] input[type=file]")
      .setInputFiles({ name: "demo.png", mimeType: "image/png", buffer });
    await click("Freeze contested share");
    await p.getByText(/Only an independent reviewer/).waitFor();
    await visit("Reviewer", "/orders/hdpe");
    await click("Overturn & Accept");
    await visit("Buyer", "/orders/hdpe");
    assert((await p.locator("main").innerText()).includes("₹3,600"));
    await visit("Buyer", "/ledger");
    await p.getByText("Balanced").first().waitFor();
    console.log(
      "Dual handover, revocation, photo evidence, independent decision and reconciliation passed",
    );
    assert.deepEqual([...new Set(errors)], []);
  } finally {
    await b?.close();
    server.httpServer.close();
  }
})().catch((e) => {
  console.error(e);
  process.exitCode = 1;
});
