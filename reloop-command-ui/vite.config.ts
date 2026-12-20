import { assistant } from "./aiServer.ts";
import { policyFor } from "./src/materials.ts";
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import tailwindcss from "@tailwindcss/vite";

export default defineConfig(({ mode }) => {
  const test = mode === "integration";
  const apiTarget = process.env.VITE_API_PROXY_TARGET || "http://127.0.0.1:4000";
  return {
    worker: { format: "es" },
    plugins: [
      tailwindcss(),
      react(),
      {
        name: "sorting",
        configureServer: assistant,
        configurePreviewServer: assistant,
      },
      {
        name: "pilot-policy",
        configureServer: policy,
        configurePreviewServer: policy,
      },
    ],
    server: {
      host: "127.0.0.1",
      port: test ? 5188 : 5197,
      strictPort: true,
      cors: false,
      proxy: {
        "/api": {
          target: apiTarget,
          changeOrigin: true,
        },
      },
    },
    preview: {
      proxy: {
        "/api": {
          target: apiTarget,
          changeOrigin: true,
        },
      },
    },
  };
});
function policy(
  server: import("vite").ViteDevServer | import("vite").PreviewServer,
) {
  server.middlewares.use("/pilot-policy", (req, res) => {
    const q = new URL(req.url || "/", "http://localhost").searchParams;
    const stream = q.get("stream") || "";
    const decision = policyFor(stream);
    const status =
      q.has("report") && decision === "Eligible to list"
        ? "Report only"
        : decision;
    res.setHeader("Content-Type", "application/json");
    res.end(JSON.stringify({ status }));
  });
}
