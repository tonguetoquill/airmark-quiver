// What `quillmark check` passes and this gate does not:
// - a quill version that declares no example, its fields' `example:` and its
//   kinds' `body.example`;
// - an example that renders with a warning;
// - templates/templates.json naming no publisher, an entry missing a field,
//   a repeated id or file, a template file no entry names, and a template that
//   fails to render or renders with a warning;
// - a package mirrors.json records whose copy was edited here.
// A `typst::pdf_ua` warning does not fail: the render exports a tagged PDF that
// makes no PDF/UA-1 claim.
// Each also renders to Word where its quill does. A `docx::` warning fails unless
// Word keeps the content frozen or lays it out its own way (WORD_TOLERATED), or
// it is a loss `WORD_KNOWN` records for that render. A recorded loss that no
// longer fires fails too, so the record only shrinks.

import { readFileSync, readdirSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

import { Engine, init } from "@quillmark/wasm";
import { fromDir } from "@quillmark/quiver/node";

import { mirrorFailures } from "./mirror.mjs";

const repoRoot = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const templatesDir = join(repoRoot, "templates");

const WORD_TOLERATED = new Set([
  "docx::columns_flattened",
  "docx::direction_dropped",
  "docx::equation_text",
  "docx::font_not_embedded",
  "docx::footnote_frozen",
  "docx::form_field_declined",
  "docx::label_mismatch",
  "docx::link_internal",
  "docx::link_script",
  "docx::list_marker_replaced",
  "docx::page_number_frozen",
  "docx::rasterized",
  "docx::spacing_dropped",
  "docx::toc_frozen",
]);

const WORD_KNOWN = {
  // The chart sets text in medium, semibold and extra bold, and Word holds a regular and a bold.
  "cyber_career_plan@0.1.0 example": ["docx::font_weight_flattened"],
};

const failures = [];
const fail = (what, message) => failures.push(`${what}: ${message}`);

for (const [path, message] of mirrorFailures()) fail(path, message);

const { Document } = await init();
const quiver = await fromDir(repoRoot);
const engine = new Engine();

async function renderClean(what, quill, doc) {
  const result = await engine.render(quill, doc, { format: "pdf" });
  const warnings = [...(doc.warnings ?? []), ...(result.warnings ?? [])].filter(
    (w) => w.code !== "typst::pdf_ua",
  );
  for (const w of warnings) fail(what, `${w.code}${w.path ? ` at ${w.path}` : ""}: ${w.message}`);
  const word = (await engine.supportedFormats(quill)).includes("docx") ? await renderWord(what, quill, doc) : 0;
  if (!warnings.length && !word) console.log(`✓ ${what}`);
}

async function renderWord(what, quill, doc) {
  const { warnings } = await engine.render(quill, doc, { format: "docx" });
  const known = new Set(WORD_KNOWN[what] ?? []);
  const fired = new Set(warnings.map((w) => w.code));
  let failed = 0;
  for (const w of warnings) {
    if (!w.code?.startsWith("docx::") || WORD_TOLERATED.has(w.code) || known.has(w.code)) continue;
    fail(`${what} (Word)`, `${w.code}: ${w.message}`);
    failed++;
  }
  for (const code of known) {
    if (fired.has(code)) continue;
    fail(`${what} (Word)`, `${code} no longer fires; remove it from WORD_KNOWN`);
    failed++;
  }
  return failed;
}

let examples = 0;
for (const name of quiver.quillNames()) {
  for (const version of quiver.versionsOf(name)) {
    const ref = `${name}@${version}`;
    let doc;
    try {
      const quill = await quiver.getQuill(ref);
      doc = quill.exampleDocument();
      if (!doc) {
        fail(ref, "declares no example");
        continue;
      }
      examples++;
      await renderClean(`${ref} example`, quill, doc);
    } catch (error) {
      fail(ref, error?.message ?? String(error));
    } finally {
      doc?.free();
    }
  }
}

const { publisher, templates: manifest } = JSON.parse(
  readFileSync(join(templatesDir, "templates.json"), "utf8"),
);
if (typeof publisher !== "string" || publisher.trim() === "") {
  fail("templates.json", "`publisher` is not a non-empty string");
}
if (!Array.isArray(manifest)) {
  fail("templates.json", "`templates` is not an array");
} else {
  const ids = new Set();
  const files = new Set();
  for (const entry of manifest) {
    const id = entry.id ?? "(no id)";
    for (const key of ["id", "name", "description", "file"]) {
      if (typeof entry[key] !== "string" || entry[key] === "") fail(id, `\`${key}\` is not a non-empty string`);
    }
    if (!Array.isArray(entry.tags) || entry.tags.some((t) => typeof t !== "string")) {
      fail(id, "`tags` is not an array of strings");
    }
    if (ids.has(entry.id)) fail(id, "id is not unique");
    if (files.has(entry.file)) fail(id, `\`${entry.file}\` is named by another entry`);
    ids.add(entry.id);
    files.add(entry.file);
  }
  for (const file of readdirSync(templatesDir)) {
    if (file.endsWith(".md") && !files.has(file)) fail(file, "no manifest entry names it");
  }

  for (const entry of manifest) {
    let doc;
    try {
      doc = Document.parse(readFileSync(join(templatesDir, entry.file), "utf8"));
      if (!doc.quillRef) {
        fail(entry.id, "names no `$quill`");
        continue;
      }
      const quill = await quiver.getQuill(doc.quillRef);
      await renderClean(`${entry.id} (${doc.quillRef})`, quill, doc);
    } catch (error) {
      fail(entry.id, error?.message ?? String(error));
    } finally {
      doc?.free();
    }
  }
}

if (failures.length) {
  for (const f of failures) console.error(`✗ ${f}`);
  process.exit(1);
}
console.log(`${examples} examples and ${manifest.length} templates render against this quiver`);
