// render_fixture.mjs — render a usaf_biography fixture to PDF through the real
// Engine (@quillmark/wasm) and @quillmark/quiver. With no fixture, renders the
// document the schema seeds. An image the fixture names is read from the file
// at that key beside the fixture.
//
// Usage: node design/usaf_biography/render_fixture.mjs [fixture.md] <output.pdf>
//
// Run it from the repo root so that `@quillmark/*` resolve from node_modules.

import { readFileSync, writeFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { dirname, join, resolve } from "node:path";

import { Engine, init } from "@quillmark/wasm";
import { fromDir } from "@quillmark/quiver/node";

const __dirname = dirname(fileURLToPath(import.meta.url));
const repoRoot = resolve(__dirname, "../..");

const args = process.argv.slice(2);
if (args.length === 0) {
  console.error("Usage: node design/usaf_biography/render_fixture.mjs [fixture.md] <output.pdf>");
  process.exit(1);
}
const [fixturePath, outputPath] = args.length === 1 ? [null, args[0]] : args;

const { Document } = await init();

const quiver = await fromDir(repoRoot);
const engine = new Engine();
const quill = await quiver.getQuill("usaf_biography@0.0.1");

const doc = fixturePath
  ? Document.parse(readFileSync(resolve(fixturePath), "utf8"))
  : quill.seedDocument();

const attachments = fixturePath
  ? Object.fromEntries(
      quill.references(doc).map((key) => [key, readFileSync(join(dirname(resolve(fixturePath)), key))]),
    )
  : {};

let result;
try {
  result = await engine.render(quill, doc, undefined, undefined, attachments);
} finally {
  doc.free();
}

for (const d of result.warnings ?? []) console.warn(`warning: ${d.message}`);

const artifact = result.artifacts[0];
const bytes = artifact.bytes ?? artifact.data;
writeFileSync(resolve(outputPath), Buffer.from(bytes));
console.log(`wrote ${outputPath} (${bytes.length} bytes, ${result.artifacts.length} page(s))`);
