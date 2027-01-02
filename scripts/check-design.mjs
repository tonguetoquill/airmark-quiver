// Runs what design/ holds, which `npm test` does not reach:
// - every design/<quill>/fixtures/*.md renders, on the version it names and on
//   the quill's newest, with no warning EXPECTED does not list;
// - a design/<quill>/validate_*.py measures each of those renders;
// - each sweep in SWEEPS passes.
// Needs `pdftotext` on PATH, and python3 with pymupdf and pyyaml.
//
// Usage: node scripts/check-design.mjs [quill]

import { execFile } from "node:child_process";
import { existsSync, mkdtempSync, readFileSync, readdirSync, writeFileSync } from "node:fs";
import { availableParallelism, tmpdir } from "node:os";
import { basename, dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

import { Engine, init } from "@quillmark/wasm";
import { fromDir } from "@quillmark/quiver/node";

const repoRoot = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const designDir = join(repoRoot, "design");
const only = process.argv[2];
// The date the validators take `date: today` to print.
const TODAY = "2026-10-13";

const EXPECTED = {
  "army_memo/max5_overflow.md": ["validation::cardinality"],
};

const SWEEPS = [
  "cyber_career_plan/check_one_page.mjs",
  "usaf_memo/check_signature_company.mjs",
  "usaf_memo/check_signer_rows.mjs",
];

const failures = [];
const { Document } = await init();
const quiver = await fromDir(repoRoot);
const engine = new Engine();
const out = mkdtempSync(join(tmpdir(), "design-"));

const run = (command, args) =>
  new Promise((done) => {
    execFile(command, args, { cwd: repoRoot, maxBuffer: 1 << 26 }, (error, stdout, stderr) =>
      done({ ok: !error, output: `${stdout}${stderr}`.trim() || String(error ?? "") }),
    );
  });

const quills = readdirSync(designDir, { withFileTypes: true })
  .filter((entry) => entry.isDirectory() && (!only || entry.name === only))
  .map((entry) => entry.name);
if (quills.length === 0) failures.push(`design/${only ?? ""}: no such directory`);

const jobs = SWEEPS.filter((path) => quills.includes(path.split("/")[0])).map((path) => async () => {
  const { ok, output } = await run("node", [join("design", path)]);
  if (!ok) failures.push(`${path}\n${output.split("\n").slice(-20).join("\n")}`);
});

let renders = 0;
for (const name of quills) {
  const fixturesDir = join(designDir, name, "fixtures");
  if (!existsSync(fixturesDir)) continue;
  const validators = readdirSync(join(designDir, name)).filter((file) => /^validate_.*\.py$/.test(file));
  const newest = quiver.versionsOf(name)[0];
  for (const file of readdirSync(fixturesDir).filter((entry) => entry.endsWith(".md"))) {
    const source = readFileSync(join(fixturesDir, file), "utf8");
    const pinned = /^\$quill: *(\S+)/m.exec(source)?.[1];
    const named = (await quiver.getQuill(pinned)).metadata.version;
    const attachments = Object.fromEntries(
      readdirSync(fixturesDir)
        .filter((entry) => /\.(jpe?g|png)$/.test(entry))
        .map((entry) => [entry, readFileSync(join(fixturesDir, entry))]),
    );
    for (const version of new Set([named, newest])) {
      const ref = `${name}@${version}`;
      const what = `${name}/${file} on ${ref}`;
      let doc;
      try {
        doc = Document.parse(source.replace(/^\$quill: .*/m, `$quill: ${ref}`));
        const quill = await quiver.getQuill(ref);
        const result = await engine.render(quill, doc, { format: "pdf" }, TODAY, attachments);
        renders++;
        const expected = new Set(EXPECTED[`${name}/${file}`]);
        const seen = new Set();
        for (const w of [...(doc.warnings ?? []), ...(result.warnings ?? [])]) {
          seen.add(w.code);
          if (w.code !== "typst::pdf_ua" && !expected.has(w.code)) failures.push(`${what}: ${w.code}: ${w.message}`);
        }
        for (const code of expected) if (!seen.has(code)) failures.push(`${what}: ${code} no longer fires; remove it from EXPECTED`);
        const pdf = join(out, `${basename(file, ".md")}-${ref}.pdf`);
        writeFileSync(pdf, result.artifacts[0].bytes);
        for (const validator of validators) {
          jobs.push(async () => {
            const { ok, output } = await run("python3", ["-I", join("design", name, validator), join("design", name, "fixtures", file), pdf]);
            if (!ok) failures.push(`${what}: ${validator}\n${output.split("\n").filter((l) => !/\bPASS\b|\bSKIP\b/.test(l)).join("\n")}`);
          });
        }
      } catch (error) {
        failures.push(`${what}: ${error?.diagnostics?.map((d) => d.message).join("; ") || error}`);
      } finally {
        doc?.free();
      }
    }
  }
}

const queue = jobs.values();
await Promise.all(
  Array.from({ length: availableParallelism() }, async () => {
    for (const job of queue) await job();
  }),
);

for (const failure of failures) console.error(`✗ ${failure}`);
if (failures.length) process.exit(1);
console.log(`${renders} fixture renders and ${jobs.length} layout checks pass`);
