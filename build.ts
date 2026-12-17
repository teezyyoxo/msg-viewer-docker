import { cp, rm, mkdir } from "node:fs/promises";

const outdir = "./build";
await rm(outdir, { recursive: true, force: true });
await mkdir(outdir);
await cp("./lib/resources", outdir, { recursive: true });

// Resolve nested CSS imports from their original files before bundling.
const result = await Bun.build({
  entrypoints: ["./lib/index.html"],
  outdir,
  minify: true,
  target: "browser",
});
if (!result.success) throw new AggregateError(result.logs, "Viewer build failed");
