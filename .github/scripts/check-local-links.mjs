import { readdir, readFile, access } from "node:fs/promises";
import { join, dirname, resolve, extname } from "node:path";

const root = process.cwd();
const htmlFiles = [];
async function walk(dir) {
  for (const entry of await readdir(dir, { withFileTypes: true })) {
    if (entry.isDirectory() && ![".git", "node_modules"].includes(entry.name)) await walk(join(dir, entry.name));
    else if (entry.isFile() && entry.name.endsWith(".html")) htmlFiles.push(join(dir, entry.name));
  }
}
await walk(root);
const missing = [];
const localAttr = /\\b(?:href|src|poster)\\s*=\\s*(["'])(.*?)\\1/gi;
for (const file of htmlFiles) {
  const html = await readFile(file, "utf8");
  for (const match of html.matchAll(localAttr)) {
    const raw = match[2].trim();
    if (!raw || /^(?:https?:|mailto:|tel:|data:|javascript:|blob:|#)/i.test(raw) || raw.startsWith("//")) continue;
    if (!raw.startsWith("./") && !raw.startsWith("../") && !raw.startsWith("/")) continue;
    const clean = decodeURIComponent(raw.split(/[?#]/, 1)[0]);
    let target = clean.startsWith("/") ? resolve(root, "." + clean) : resolve(dirname(file), clean);
    if (clean.endsWith("/") || !extname(target)) target = join(target, "index.html");
    try { await access(target); }
    catch { missing.push({ from: file.slice(root.length + 1), reference: raw, target: target.slice(root.length + 1) }); }
  }
}
if (missing.length) {
  for (const item of missing) console.error("[MISSING LOCAL ASSET]", item.from, "->", item.reference, "(expected", item.target + ")");
  console.error("Found " + missing.length + " missing local reference(s).");
  process.exit(1);
}
console.log("Validated local href/src/poster references in " + htmlFiles.length + " HTML files.");
