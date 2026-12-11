import { readdir, readFile } from "node:fs/promises";
import { join } from "node:path";
import { spawnSync } from "node:child_process";

const root = process.cwd();
const ignored = new Set([".git", "node_modules", ".github"]);
const htmlFiles = [];
async function walk(dir) {
  for (const entry of await readdir(dir, { withFileTypes: true })) {
    if (entry.isDirectory()) {
      if (!ignored.has(entry.name)) await walk(join(dir, entry.name));
    } else if (entry.isFile() && entry.name.endsWith(".html")) {
      htmlFiles.push(join(dir, entry.name));
    }
  }
}
await walk(root);
let errors = 0;
for (const file of htmlFiles) {
  const html = await readFile(file, "utf8");
  const scripts = [...html.matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script>/gi)];
  let index = 0;
  for (const [, attrs, code] of scripts) {
    if (/\bsrc\s*=/.test(attrs) || !code.trim()) continue;
    const result = spawnSync(process.execPath, ["--check", "--input-type=commonjs"], {
      input: code, encoding: "utf8"
    });
    index++;
    if (result.status !== 0) {
      errors++;
      process.stderr.write("\n[JS ERROR] " + file + " inline script " + index + "\n" + result.stderr + "\n");
    }
  }
}
if (errors) {
  process.stderr.write("\nValidation failed: " + errors + " inline script(s) have syntax errors.\n");
  process.exit(1);
}
console.log("Validated inline JavaScript in " + htmlFiles.length + " HTML files.");
