const { chromium } = require("playwright");
(async () => {
  const b = await chromium.launch({ channel: "msedge" });
  const p = await b.newPage({ viewport: { width: 1440, height: 940 } });
  p.setDefaultTimeout(30000);
  try {
    p.on("pageerror", (e) => console.log(e.message));
    p.on("response", (r) => {
      if (r.url().includes("/api/")) console.log(r.url(), r.status());
    });
    const click = async (name) =>
      p.getByRole("button", { name, exact: true }).first().click();
    await p.goto("http://127.0.0.1:5180/");
    await click("Enter");
    const title = "T2T demo · clean cartons";
    await p.getByRole("button", { name: "List Material Lot" }).waitFor();
    await p.waitForTimeout(2000);
    if (!(await p.getByText(title).count())) {
      await click("List Material Lot");
      await p.locator("form input[type=text]").first().fill(title);
      await p.locator("form input[type=text]").nth(1).fill("Hyderabad pilot");
      await click("Publish Live");
      await p.getByText(title).first().waitFor();
    }
    await p.getByText(title).first().waitFor();
    console.log("listing persisted");
    await click("Scrap waste");
    await p.waitForTimeout(1300);

    if (!(await p.getByText("T2T demo pickup").count())) {
      await p.getByRole("button", { name: /Paper/ }).first().click();
      await p.locator("form input[type=text]").fill("T2T demo pickup");
      await click("Book EV Pickup Now");
      await p.getByText(/Pickup confirmed/).waitFor();
    }
    await click("Inspect Journey");
    await p.getByText("Kilogram Traceability").waitFor();
    await p.waitForTimeout(800);
    console.log((await p.innerText("body")).slice(0, 400));
  } catch (e) {
    console.log((await p.innerText("body")).slice(0, 400));
    throw e;
  } finally {
    await b.close();
  }
})();
