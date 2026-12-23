// Copies a Typst package from the repository that owns it into a quill, and
// records the commit and a hash of the copy in mirrors.json:
//
//   node scripts/mirror.mjs quills/<name>/<x.y.z>/packages/<package> [ref]
//
// `ref` is a branch, tag or full commit, `main` by default. The package's first
// copy also takes `--from <url>`; a later one reads the repository off the
// record of an earlier one.

import { execFileSync } from "node:child_process";
import { createHash } from "node:crypto";
import { existsSync, mkdirSync, mkdtempSync, readFileSync, readdirSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { basename, dirname, join, relative, resolve, sep } from "node:path";
import { fileURLToPath } from "node:url";
import { parseArgs } from "node:util";

const repoRoot = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const recordPath = join(repoRoot, "mirrors.json");
const MIRRORED = ["LICENSE*", "typst.toml", "src", "fonts"];
const TARGET = /^quills\/([^/]+)\/(\d+)\.(\d+)\.(\d+)\/packages\/([^/]+)$/;

const readRecord = () => (existsSync(recordPath) ? JSON.parse(readFileSync(recordPath, "utf8")) : {});

function hashTree(dir) {
  const files = readdirSync(dir, { recursive: true, withFileTypes: true })
    .filter((entry) => !entry.isDirectory())
    .map((entry) => relative(dir, join(entry.parentPath, entry.name)).split(sep).join("/"))
    .sort();
  const hash = createHash("sha256");
  for (const file of files) {
    const bytes = readFileSync(join(dir, file));
    hash.update(`${file}\0${bytes.length}\0`).update(bytes);
  }
  return hash.digest("hex");
}

const parseTarget = (path) => {
  const match = TARGET.exec(path);
  if (!match) return null;
  const [, quill, major, minor, patch, name] = match;
  return { quill, name, version: [major, minor, patch].map(Number) };
};
const compare = (a, b) => a[0] - b[0] || a[1] - b[1] || a[2] - b[2];

/**
 * What is wrong with the mirrored packages, as `[path, message]` pairs: a copy
 * that differs from its record, and a quill version newer than a mirrored one
 * whose copy of that package has no record.
 */
export function mirrorFailures() {
  const record = readRecord();
  const failures = [];
  const first = new Map();
  for (const [path, { repository, sha256 }] of Object.entries(record)) {
    const target = parseTarget(path);
    if (!target || !existsSync(join(repoRoot, path))) {
      failures.push([path, "mirrors.json records a package that is not there"]);
      continue;
    }
    if (hashTree(join(repoRoot, path)) !== sha256) {
      failures.push([path, `differs from its copy of ${repository}; change it there and run scripts/mirror.mjs`]);
    }
    const key = `${target.quill}/${target.name}`;
    if (!first.has(key) || compare(target.version, first.get(key).version) < 0) first.set(key, { ...target, repository });
  }
  for (const { quill, name, version, repository } of first.values()) {
    for (const entry of readdirSync(join(repoRoot, "quills", quill))) {
      const path = `quills/${quill}/${entry}/packages/${name}`;
      const target = parseTarget(path);
      if (!target || record[path] || compare(target.version, version) < 0 || !existsSync(join(repoRoot, path))) continue;
      failures.push([path, `is not a recorded copy of ${repository}; run scripts/mirror.mjs`]);
    }
  }
  return failures;
}

function mirror(path, ref, from) {
  const target = parseTarget(path);
  if (!target) throw new Error(`${path} is not quills/<name>/<x.y.z>/packages/<package>`);
  if (!existsSync(join(repoRoot, path, "../.."))) throw new Error(`${dirname(dirname(path))} does not exist`);
  const record = readRecord();
  const repository = from ?? Object.entries(record).find(([known]) => basename(known) === target.name)?.[1].repository;
  if (!repository) throw new Error(`no copy of ${target.name} is recorded; name its repository with --from <url>`);

  const checkout = mkdtempSync(join(tmpdir(), "mirror-"));
  try {
    const git = (...args) => execFileSync("git", ["-C", checkout, ...args], { maxBuffer: 2 ** 28 });
    git("init", "--quiet");
    git("fetch", "--quiet", "--depth", "1", repository, ref);
    const commit = git("rev-parse", "FETCH_HEAD").toString().trim();
    const archive = git("archive", "FETCH_HEAD", "--", ...MIRRORED);
    const dest = join(repoRoot, path);
    rmSync(dest, { recursive: true, force: true });
    mkdirSync(dest, { recursive: true });
    execFileSync("tar", ["-x", "-C", dest], { input: archive });
    record[path] = { repository, commit, sha256: hashTree(dest) };
    writeFileSync(recordPath, JSON.stringify(record, null, 2) + "\n");
    const version = /^version = "(.*)"/m.exec(readFileSync(join(dest, "typst.toml"), "utf8"))?.[1];
    console.log(`${path} is ${target.name} ${version} at ${commit}`);
  } finally {
    rmSync(checkout, { recursive: true, force: true });
  }
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const { values, positionals } = parseArgs({ allowPositionals: true, options: { from: { type: "string" } } });
  const [path, ref = "main"] = positionals;
  try {
    if (!path) throw new Error("usage: node scripts/mirror.mjs quills/<name>/<x.y.z>/packages/<package> [ref] [--from <url>]");
    mirror(path.replace(/\/$/, ""), ref, values.from);
  } catch (error) {
    console.error(error.message);
    process.exit(1);
  }
}
