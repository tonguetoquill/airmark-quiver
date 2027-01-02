// Every quill version a release tag carries is still here, or RETIRED says why.
// A document pinned to a version that is gone does not open. `0.0.x` drafts
// carry no such promise. Needs the release tags: `git fetch --tags`.

import { execFileSync } from "node:child_process";
import { existsSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const RETIRED = {
  "usaf_memo/0.4.2": "folded into 0.4.0 and 0.4.1; CHANGELOG.md tells a document's author what to change",
  "usaf_memo/0.4.3": "folded into 0.4.0 and 0.4.1; CHANGELOG.md tells a document's author what to change",
};

const repoRoot = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const git = (...args) => execFileSync("git", args, { cwd: repoRoot, encoding: "utf8" }).split("\n").filter(Boolean);

const tags = git("tag", "--list", "v*");
if (tags.length === 0) {
  console.error("✗ no release tags here; run `git fetch --tags`");
  process.exit(1);
}

const released = new Map();
for (const tag of tags) {
  for (const path of git("ls-tree", "-r", "--name-only", tag, "quills/")) {
    const version = /^quills\/([^/]+\/\d+\.\d+\.\d+)\/Quill\.yaml$/.exec(path)?.[1];
    if (version && !version.includes("/0.0.")) released.set(version, tag);
  }
}

const failures = [];
for (const [version, tag] of released) {
  const here = existsSync(join(repoRoot, "quills", version, "Quill.yaml"));
  if (!here && !RETIRED[version]) failures.push(`quills/${version} shipped in ${tag} and is gone; restore it`);
}
for (const version of Object.keys(RETIRED)) {
  if (existsSync(join(repoRoot, "quills", version))) failures.push(`${version} is here; remove it from RETIRED`);
}
for (const failure of failures) console.error(`✗ ${failure}`);
if (failures.length) process.exit(1);
console.log(`${released.size} released quill versions, ${Object.keys(RETIRED).length} of them retired`);
