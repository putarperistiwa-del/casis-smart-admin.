import { readFile, access } from "node:fs/promises";
import { resolve } from "node:path";

const root = process.cwd();
const source = await readFile(resolve(root, "sw.js"), "utf8");
const start = source.indexOf("const SHELL = [");
const end = start < 0 ? -1 : source.indexOf("];", start);
if (start < 0 || end < 0) {
  console.error("Could not find the static SHELL asset list in sw.js.");
  process.exit(1);
}

const shellText = source.slice(start, end);
const assets = [...shellText.matchAll(/["']([^"']+)["']/g)]
  .map(([, path]) => path)
  .filter(path => path.startsWith("./") && path !== "./");
if (!assets.length) {
  console.error("The service-worker SHELL list is empty or unreadable.");
  process.exit(1);
}

const missing = [];
for (const asset of new Set(assets)) {
  try {
    await access(resolve(root, asset.slice(2)));
  } catch {
    missing.push(asset);
  }
}

if (missing.length) {
  console.error("Missing service-worker precache assets:");
  for (const asset of missing) console.error(" - " + asset);
  process.exit(1);
}

console.log("Validated " + new Set(assets).size + " unique service-worker precache assets.");
