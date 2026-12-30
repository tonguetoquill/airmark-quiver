# @airmark/quiver

A [Quillmark](https://github.com/birdorbs/quillmark) source quiver of Air Force,
DAF, Army and USACE official-document quills, sourced from
[tonguetoquill-collection](https://github.com/nibsbin/tonguetoquill-collection)
and aligned to the current Quillmark spec.

Quillmark is pre-1.0. Its [stability statement](https://github.com/birdorbs/quillmark#status) says what any release can change and what every release keeps.

## Contents

| Quill                | Version | Description                                                                      |
|----------------------|---------|----------------------------------------------------------------------------------|
| `usaf_memo`          | 0.4.1   | USAF / DAF Official Memorandum (AFH 33-337), with up to four signers             |
| `usaf_memo`          | 0.4.0   | The same quill as 0.4.1, retained so documents pinned to `@0.4.0` keep resolving |
| `usaf_memo`          | 0.3.0   | Previous release, retained so documents pinned to `@0.3` keep resolving          |
| `usaf_memo`          | 0.2.0   | Previous release, retained so documents pinned to `@0.2` keep resolving          |
| `usaf_letter`        | 0.1.0   | USAF / DAF Personal Letter (AFH 33-337)                                          |
| `usaf_envelope`      | 0.0.1   | USAF / DAF envelope (AFH 33-337, chapter 22; draft)                              |
| `usaf_paper`         | 0.2.0   | Point, talking, bullet background, background, and position papers (AFH 33-337) |
| `usaf_paper`         | 0.1.1   | Previous release, retained so documents pinned to `@0.1` keep resolving          |
| `usaf_paper`         | 0.1.0   | Previous release, retained so documents pinned to `@0.1.0` keep resolving        |
| `usaf_biography`     | 0.0.1   | Official U.S. Air Force biography (AFH 33-337; draft)                            |
| `army_memo`          | 0.1.1   | U.S. Army Memorandum (AR 25-50)                                                  |
| `army_memo`          | 0.1.0   | Previous release, retained so documents pinned to `@0.1.0` keep resolving        |
| `medal_citation`     | 0.1.0   | Achievement, Meritorious Service, and Commendation Medal citations               |
| `af717`              | 0.0.1   | AF Form 717 — Performance Objectives and Feedback Form (AFI 36-2406; draft)        |
| `af4141`             | 0.2.0   | AF Form 4141 — Individual's Record of Duties and Experience (Ground Environment) |
| `af4141`             | 0.1.0   | Previous release, retained so documents pinned to `@0.1` keep resolving          |
| `daf1206`            | 0.2.0   | DAF Form 1206 — Nomination for Award                                             |
| `daf1206`            | 0.1.0   | Previous release, retained so documents pinned to `@0.1` keep resolving          |
| `daf4392`            | 0.2.0   | DAF Form 4392 — Pre-Departure Safety Briefing                                    |
| `daf4392`            | 0.1.0   | Previous release, page 2 alone, retained so documents pinned to `@0.1` keep resolving |
| `dd2875`             | 0.1.0   | DD Form 2875 — System Authorization Access Request (SAAR)                        |
| `afto244`            | 0.0.1   | AFTO Form 244 — Industrial/Support Equipment Record (TO 00-20-1)                 |
| `daf1800`            | 0.0.1   | DAF Form 1800 — Operator's Inspection Guide and Trouble Report (DAFI 24-302)     |
| `afmc_moa`           | 0.0.1   | DoD Memorandum of Agreement (DoDI 4000.19)                                       |
| `classic_resume`     | 0.3.0   | Classic single-page resume                                                       |
| `classic_resume`     | 0.2.0   | Previous release, retained so documents pinned to `@0.2` keep resolving          |
| `classic_resume`     | 0.1.0   | Previous release, retained so documents pinned to `@0.1` keep resolving          |
| `cyber_career_plan`  | 0.1.0   | 17X Cyber Operations Officer career plan: current assignment, vectors and record |
| `usace_report`       | 0.0.1   | USACE technical memorandum, report (MMR, MRR, EDR, DDR, Feasibility Study, Phase 1A) or report appendix (Portland District ENC; draft) |

## Install

```bash
npm install @airmark/quiver @quillmark/quiver @quillmark/wasm
```

This package ships the source-quiver assets (`quills/`) and the
official [templates](#templates), and exposes no JavaScript API. Loading is `@quillmark/quiver`'s, rendering is
`@quillmark/wasm`'s.

## Usage

### Load from the installed directory (Node)

Resolve this package's `package.json` from your own module — your dependencies are
reachable from you, not from the loader's install location — and hand its
directory to `fromDir`:

```ts
import { createRequire } from 'node:module';
import { dirname } from 'node:path';
import { Engine, init } from '@quillmark/wasm';
import { fromDir } from '@quillmark/quiver/node';

// `init` is the only door to `Document`: there is no static export to reach early.
const { Document } = await init();

const root = dirname(createRequire(import.meta.url).resolve('@airmark/quiver/package.json'));
const quiver = await fromDir(root);
const engine = new Engine();

const doc = Document.parse(`~~~yaml
$quill: usaf_memo@0.4
addressing:
  memo_for: ORG/SYMBOL
  memo_from: |-
    ORG/SYMBOL

    Organization Name

    123 Street Ave

    City ST 12345-6789
  subject: Hello Quillmark
  signature_block: |-
    FIRST M. LAST, Rank, USAF

    Duty Title
~~~

Body of the memo.`);

const quill = await quiver.getQuill(doc.quillRef);
const { artifacts } = await engine.render(quill, doc, { format: 'pdf' });
```

A quill from `getQuill` is borrowed: every caller asking for that ref gets the
same instance, so it is not yours to `free()`.

### Load over HTTP (browser)

A browser cannot read the source layout, so pack it at deploy time and serve the
output as static files:

```ts
import { build } from '@quillmark/quiver/node'; // build step
await build(root, './public/quivers/airmark');
```

```ts
import { Quiver } from '@quillmark/quiver'; // browser runtime
const quiver = await Quiver.fromBuiltUrl('/quivers/airmark/');
```

## Layout

This package is a [source quiver](https://www.npmjs.com/package/@quillmark/quiver)
conforming to the canonical layout:

```
quills/
  <name>/
    <x.y.z>/
      Quill.yaml
      plate.typ
      assets/
      packages/
templates/
  templates.json
  <file>.md
```

## Templates

`templates/` holds the official starter documents Tongue to Quill offers in its
template library. They sit beside the quiver rather than inside it: the quiver
loaders never read them, and a consumer reaches them as files, through
`@airmark/quiver/templates/templates.json` and the Markdown it names. The
manifest is `{ publisher, templates }`: `publisher` is the name the templates
are published under, `Airmark`, which Tongue to Quill's template library shows
as their author, and each `templates` entry is
`{ id, name, description, file, tags }`. Every listed template is live.

An entry's `id` is permanent. Tongue to Quill derives the template's row id and
its shareable short code from it, so renaming one retires the old template (its
stars and its short code with it) and publishes a new one. Removing an entry
retires it the same way.

`npm test` renders every template against this quiver after `quillmark check`, and
a warning fails it as an error does, so a quill change that breaks a template
fails here rather than on the app's build. A `typst::pdf_ua` warning is the
exception: the render exports a tagged PDF that makes no PDF/UA-1 claim.

Each example and template also renders to Word where its quill does. A `docx::`
warning fails it unless Word keeps the content frozen or lays it out its own way,
or the loss is one `WORD_KNOWN` in `scripts/check.mjs` records for that render. A
recorded loss that stops firing fails too, so remove it there once it is fixed.

## Working on a quill

How to shape a quill is the [`quillmark` plugin](https://github.com/birdorbs/quillmark-js/tree/main/plugins/quillmark)'s,
which [`.claude/settings.json`](.claude/settings.json) enables for Claude Code in
this repository. A new quill starts from the sibling that models its shape:
`usaf_memo` for a flat form with a prose body, `classic_resume` for reorderable
sections, `cyber_career_plan` for data the plate computes from, `medal_citation`
for a fixed one-page form.

Two verbs, and they answer different questions.

Both verbs are [`quillmark`](https://www.npmjs.com/package/quillmark)'s, the quill
author's toolchain. It carries `@quillmark/quiver` and `@quillmark/wasm` at exact
versions, so upgrading it upgrades the format the quiver is packed in and
the wasm the gate renders through. This collection pins the same two versions
for `scripts/check.mjs`, which renders through them.

**Does it work?** `quillmark check` loads the collection with `fromDir`, compiles
every quill, and renders each one's seed, every field absent but what a card
kind's `seed:` writes and rendering its `default:` or its blank, and its
example, one filled-in page of made-up values: the seed with each field's
`example:` and each kind's `body.example` committed, one card per kind.
`npm test` then fails a quill that declares no example or whose example warns,
and a template that warns.
It is the gate CI runs, so a validation failure surfaces here rather than on a
consumer's build:

```bash
npm install
npm test
```

The gate renders one answer per quill, so a page with a long list or a
wrapping value in it is a design fixture's to exercise (`design/`).

**What is it like to use?** `npm run dev` is `quillmark serve --watch`: it packs
this quiver, drafts included, serves the Quillmark App over it with the author's
controls on `localhost:4175`, and repacks and reloads the page on every save —
pick a quill, edit its example (or, with **Examples** off, its seed), watch it
paint, read the diagnostics. The app is the CLI's own, so there is nothing to
install for it and nothing to keep in step.

Editing a quill into an invalid state is not a failure of the loop: it packs,
and the page says what is wrong with that quill and where, while the others stay
usable.

`quillmark check` is what CI blocks on, so the gate is authoritative and the app
is advisory, though both render through the wasm the CLI carries.

[`app.yaml`](app.yaml) configures the app for `serve` and `build` alike: its name
and description in the head, a link to this repository, and the author's
controls (**Examples**, **Edit source** and the wasm stamp) on a deployed page,
which a deploy otherwise hides. `quillmark check` holds it to what `serve`
refuses.

`npm run build` writes the arrangement a deploy serves into `dist/` — the app
at the root, a built quiver at `quiver/` beneath it — without serving it. It
passes `--drafts`, so the `0.0.x` prototypes are packed beside the releases.
CI uploads that on every run, so a pull request — a fork's included — is
reviewed by downloading the artifact and serving the directory with any static
server, or with `npx quillmark serve <dir>/quiver`, which serves the packed
quills in the CLI's own app. The app does not open the templates; `npm test` is
what gates them.

### A package another repository owns

`usaf_memo`'s Typst package is edited in [`typst-usaf-memo`](https://github.com/tonguetoquill/typst-usaf-memo), and from `0.4.0` the quill carries a copy of a commit there. [`mirrors.json`](mirrors.json) records the commit and a hash of the copy, and `npm test` fails when the copy is edited here or a newer version carries a package with no record. To take a new package version, point the quill's plate at it and mirror over the copy, in a new quill version where documents would open or print differently in a way their authors did not ask for:

```bash
node scripts/mirror.mjs quills/usaf_memo/<x.y.z>/packages/tonguetoquill-usaf-memo
```

It copies `main` unless a branch, tag or full commit follows the path.

`main` is deployed to GitHub Pages by `.github/workflows/studio.yml`, which runs
that same command and keeps the deploy here: nothing outside this repository
holds `pages: write`.

`vercel.json` deploys the same layout to Vercel for pull requests only, so a
pull request gets a preview URL instead of an artifact to download; it turns off
deploys of `main`, which Pages serves. It carries the build, the output directory
and the one cache rule a host owes this layout — `assets/*` immutable, which is
the app's own bundle, and everything else already right by default. Importing
the repository is the rest of the setup.

## License

[Apache-2.0](LICENSE), the quill packages under `quills/` included, except
`classic_resume`'s `ttq-classic-resume`, which is MIT. Two things a quill
carries are not the project's to license: the fonts its package bundles, which
keep their own upstream terms — see the `packages/` directory inside each quill
— and the DoD and DoW seals under `quills/*/*/assets/`, which are US
Government insignia and whose use is governed as such.
