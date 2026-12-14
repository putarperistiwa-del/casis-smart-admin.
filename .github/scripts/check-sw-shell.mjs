import { readFile, access } from "node:fs/promises";
import { resolve } from "node:path";

const root = process.cwd();
const source = await readFile(resolve(root, "sw.js"), "utf8");
const match = source.match(/const\\s+SHELL\\s*=\\s*\\[([\\s\\S]*?)\\];/);
if (!match) {
  console.error("Could not find the static SHELL asset list in sw.js.");
  process.exit(1);
}

const assets = [...match[1].matchAll(/["'](\\.\\/[^"']+)["']/g)]
  .map(([, path]) => path);
if (!assets.length) {
  console.error("The service-worker SHELL list is empty or unreadable.");
  process.exit(1);
}

const missing = [];
for (const asset of new Set(assets)) {
  const localPath = asset.replace(/^\\.\\//, "");
  try {
    await access(resolve(root, localPath));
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
