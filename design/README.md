# design/

Development scaffolding for quills — fixtures, render helpers, and validators.

This directory lives **outside `quills/`** on purpose: `package.json` publishes
`quills` and `templates` only, so nothing here ships to npm consumers.

## Official forms

Where the pages in an acroform quill's `form.pdf` come from. `npx quillmark adopt <form.pdf>` takes the fields off and leaves the pages.

- `af4141@0.2.0`: AF Form 4141, 20250729, from `samples/af4141-fillable.pdf` in [`formalizer`](https://github.com/tonguetoquill/formalizer).
- `daf4392@0.2.0`: DAF Form 4392, 20241210, from `samples/daf4392_prepared.pdf` there. The published form adds and removes itinerary rows, and this copy is laid out with 8.
- `daf1206@0.2.0`: DAF Form 1206, 20240313, from `test/fixtures/DAF1206_Nomination_for_Award.pdf` in [`quillify`](https://github.com/tonguetoquill/quillify).

## afmc_moa

Fixtures and a structural validator for the `afmc_moa` quill.

```sh
# render a fixture to PDF (run from the repo root)
node design/afmc_moa/render_fixture.mjs design/afmc_moa/fixtures/maximal.md /tmp/max.pdf

# check the rendered PDF against DoDI 4000.19 structural requirements
python3 design/afmc_moa/validate_moa.py design/afmc_moa/fixtures/maximal.md /tmp/max.pdf
```

`validate_moa.py` needs `pymupdf` and `pyyaml`.

`minimal.md` is a non-reimbursable MOA (no Attachment A); `maximal.md` is a
reimbursable one with two card-driven attachments, so it exercises the
Attachment A/B/C lettering.

## army_memo

Fixtures, a render helper, and a layout check for the `army_memo` quill.

```sh
# render a fixture (run from the repo root; .png writes one image per page,
# anything else a PDF; the trailing date is the one `date: today` prints)
node design/army_memo/render_fixture.mjs design/army_memo/fixtures/basic.md /tmp/basic.pdf 2026-10-13

# with no fixture, renders the document the schema seeds
node design/army_memo/render_fixture.mjs /tmp/seed.pdf 2026-10-13

# measure the rendered PDF against AR 25-50 (`seed` in place of a fixture
# measures a seed render)
python3 -I design/army_memo/validate_memo.py design/army_memo/fixtures/basic.md /tmp/basic.pdf
```

`validate_memo.py` needs `pymupdf` and `pyyaml`, and `node` for a render of its
own that it reads for the quill, document and render warnings. It prints PASS,
FAIL or SKIP for each item of the layout checklist, C01 to C59; `-v` lists
every measurement behind them. AR 25-50 places each
element a stated number of lines below the one before it, so the check reads
those offsets in lines, 1.15 times the font size, and everything else in points
on the page. It measures glyph by glyph: the gap after a sentence's period is
read against AR 25-50's rule for where a sentence ends, not against a list of
the fixture's sentences.

The fixtures, by what each reaches that the others do not:

- `basic.md`: the anchors every position is measured from, from the office
  symbol to the signature block, and the single space after `Mr.` and `L.`.
- `two_page_suspense.md`: a suspense date, a wrapped address and subject, an
  authority line typed in lowercase without its colon over a staff officer's
  signature, and a last paragraph that splits two lines and two so the closing
  never starts a page alone.
- `thru_single.md`, `thru_multiple.md`: one and two THRU offices a blank line
  apart, each with a signature and a comment field spanning its address and the
  blank line below, and a blank date's `Date` field.
- `multiple_address.md`: five addresses under an office-symbol line whose
  contract number does not fit beside the symbol and takes the second line,
  with the DoD seal.
- `max5_overflow.md`: six addresses and six letterhead lines, which warn
  `validation::cardinality` and still render.
- `see_distribution.md`: SEE DISTRIBUTION, an eight-entry distribution list,
  two described enclosures and a CF list, all printed in capitals.
- `distribution_next_page.md`: a body long enough that `DISTRIBUTION:` fits
  under the closing and its first entry does not, so the label reads
  `DISTRIBUTION: (see next page)` and the list starts the next page.
- `mfr.md`: a memorandum for record whose one paragraph is unnumbered and whose
  subparagraphs are lettered.
- `closing.md`: a single reference, a civilian signature block that wraps, a
  mixed enclosure listing (`1–3.  as`), and `CF: (w/o encls)`.
- `encl_one_as.md`, `encl_two_as.md`, `encl_one_described.md`,
  `encl_many_described.md`: the other enclosure forms, `Encl`, `Encls`, `Encl`
  over its description, and `4 Encls` numbered.
- `deep_nesting.md`: four levels of subparagraph, a `10.`, and every case the
  sentence rule decides, each inside a line where its gap can be measured.
- `cui.md`, `secret_banner.md`: black banners, and the CUI block on page 1,
  which the text stops above.
- `cui_keep.md`, `cui_long_poc.md`: a short CUI block over a closing that
  carries two lines of the last paragraph to page 2, and a POC wide enough that
  the block's last line would meet the bottom banner at `usaf_memo`'s height.
- `font11.md`: `basic.md` at 11pt, where the line and the office symbol's
  position scale and the letterhead does not.
- `clp_example2.md`: the second example memorandum's content, a table among it.
  The table sets in the 12pt body face, taller than the example's small link
  text, so the memo takes three pages, the count C48 asks for.
- `sentence_markup.md`: run-in headings ending in `.`, `?` and `:`, sentences
  that end against bold, italic, a link and code, a block quote and a table of
  several sentences, and the label, title and number-lead cases of the
  sentence rule.
- `blocks.md`: a heading followed by bullets, which takes its own number and
  letters the bullets under it, a fenced code block in the monospace face, a
  block quote of two paragraphs, and a sentence ending in `'Closed.'`.
- `sentence_straddle.md`: a paragraph of short sentences that the page break
  divides with two of a sentence's words on each page.
- `final_paragraph_split.md`, `final_table.md`: a last paragraph that spans a
  page on its own, and a last table that runs onto the next page; each keeps
  its last two lines or rows with the closing.
- `authority_wrapped.md`: an authority line that wraps, under a last paragraph
  that splits two lines and two.
- `distribution_one_cf.md`: a one-entry distribution list whose entry fits
  below the label while the `CF:` bound to it does not, so the list starts the
  next page.
- `typed_spacing.md`: double spaces typed in the body, a reference, a quote
  and a table cell; titles, `Class A.`, `et al.` and `pp.`; a subject whose
  date turns over whole; a spelled-out State one space from its ZIP code; a
  record number typed in parentheses, an authority line and an enclosure
  typed with closing periods.
- `body_constructs.md`: a thematic break, a list of a link, a strike and code
  alone, a paragraph that is all link and one all strike, a definition, a task
  list, and a file name wider than the column in the text and in a cell.
- `list_body.md`: a body typed as a numbered Markdown list, numbered as the
  memo's paragraphs with its nested items lettered.
- `page_end_hyphen.md`: a page break that falls inside a paragraph of
  hyphenated words, which never ends the page on a hyphen.
- `table_row_keep.md`: a table whose four-line row does not fit the page, so
  it moves whole under the repeated header.

`make_black_seal.py` writes the quill's black-ink seals from `usaf_memo`'s
color ones (AR 25-50 1-16b(3)); run it from the repo root to regenerate them.

## cyber_career_plan

Fixtures, a render helper, and a check for the `cyber_career_plan` quill.

```sh
# render a fixture (run from the repo root; .png renders an image, anything else a PDF)
node design/cyber_career_plan/render_fixture.mjs design/cyber_career_plan/fixtures/maximal.md /tmp/max.pdf

# with no fixture, renders the document the schema seeds
node design/cyber_career_plan/render_fixture.mjs /tmp/seed.pdf
```

`maximal.md` is a Captain with an adjusted year group, three constraints (one
too short for its label), three vectors branching from a Winter move, a tour
clipped by the window and one placed past it, milestones already done,
stratifications out of order, and every kind of record filled. `minimal.md` is
the other end: a 2d Lt at a six-year window with one untracked vector, no
constraints, no stratifications and no remarks. Those are the fills where a
row of the record goes rather than printing empty, and where no IDE or SDE
window is in view, so the timeline has one eligibility lane. `current.md` is
the current assignment at its
narrowest: one vector, a move on the first Summer of the window, so the block
is one half-year wide and sheds its text. It also carries courses passed
unticked, a constraint label longer than its bar, a constraint past the window,
tour lengths outside 0.5 to 4, and the `adjusted_yg: 0` older documents hold.
`long_notes.md` is a full chart under six typed paragraphs of notes, a degree
marked "(in progress)", and a stratification with no HLR: the notes area holds
what was typed and the line it is signed on, on the one page.

A career plan is a one-page leave-behind, and two levers can cost it that page:
`timeline_years` — more years narrow the columns, and a mark that wrapped to
fit one would make the timeline taller — and the typed notes. `quillmark check`
renders the near-empty seed and never sees either, so the check sweeps every
fixture across the windows the schema recommends:

```sh
node design/cyber_career_plan/check_one_page.mjs
```

## classic_resume

Fixtures and a render helper for the `classic_resume` quill.

```sh
# render a fixture to PDF (run from the repo root)
node design/classic_resume/render_fixture.mjs design/classic_resume/fixtures/maximal.md /tmp/max.pdf

# with no fixture, renders the document the schema seeds
node design/classic_resume/render_fixture.mjs /tmp/seed.pdf
```

`maximal.md` is the package's own example resume, so its render is comparable
against `thumbnail.png` upstream. At 12pt it runs onto a second page, which is
where the running head is exercised. `minimal.md` is the one the gate cannot
reach: a4 at 11pt, a contact with nothing to link, a Summary with no title,
which prints no heading, over prose and a list, a retitled section, a
Certifications list at three columns, a project with nothing to link, a job
whose details are a sentence rather than a list, and a job at each of the four fills of its second
line — both halves, each half alone, and neither, which is the fill that prints
no second line at all.

## usace_report

Fixtures and a render helper for the `usace_report` quill. A fixture's prefix
names the document it sets: `memo_` a Technical Memorandum, `report_` a
Report, `appendix_` a Report Appendix.

```sh
# render a fixture (run from the repo root; .png writes one image per page,
# anything else a PDF; the trailing date is the one `date: today` prints)
node design/usace_report/render_fixture.mjs design/usace_report/fixtures/report_maximal.md /tmp/max.png 2026-10-27

# with no fixture, renders the document the schema seeds, a Report
node design/usace_report/render_fixture.mjs /tmp/seed.pdf
```

The quill's example is a Report, so `memo_example.md` and
`appendix_example.md` are the filled-in Technical Memorandum and Report
Appendix the gate does not render.

`memo_export_controlled.md` is Distribution Statement D with Controlled Technical
Information and Export Controlled: the cover prints the full statement and
the export-control warning under the designation block. The date of
determination matches the memorandum date (19 APR 2022).

`memo_cover_off.md` sets `marking` to `banners`, so the designation block,
distribution statement and export warning land at the bottom right of the
title page and the Standard Form 901 cover does not print.

`appendix_minimal.md` fills only the letter and title. `appendix_no_cui.md` sets `marking` to
`off`, so the cover and banners drop. `appendix_maximal.md` fills every field, and
`appendix_long_values.md` wraps the title, the project name in the running header, and
a section heading and its CONTENTS line.

`appendix_export_controlled.md` is Distribution Statement D for Controlled Technical
Information and Export Controlled: the cover prints the full statement and the
export-control warning under the designation block. `appendix_cover_off.md` is the same
statement with `marking` set to `banners`, so the designation block, statement
and warning print at the bottom right of the CONTENTS page.

`appendix_executive_summary.md` fills `executive_summary` with a lead paragraph and two
headings, so page i is the EXECUTIVE SUMMARY with 1. INTRODUCTION and
2. PURPOSE, CONTENTS moves to page ii and lists EXECUTIVE SUMMARY on page i,
and with `marking` set to `banners` the designation block prints on page i.

`report_minimal.md` sets `marking` to `off` with every report field blank and no acronyms: the
title page prints MAJOR MAINTENANCE REPORT and MMR alone, the front matter is
CONTENTS on page i, and the running header is MMR. `report_maximal.md` is an MRR with
every field filled, an Other distribution, all eight executive-summary
headings, every appendix and front-matter table, headings 1 to 6, both list
kinds six levels deep, tables and equations in several sections, and a block
quote. `report_long_values.md` wraps the report number, the location lines, the
project name, the design stage, a CUI POC, an appendix title, a previous
report's number and title, an acronym's description, a SECTION heading and its
CONTENTS line, and a table header; the running header wraps to three lines and
pushes the text down.

`report_export_controlled.md` is Distribution Statement D for Controlled Technical
Information and Export Controlled: the cover prints the full statement and the
export-control warning under the designation block. `report_cover_off.md` is the same
statement with `marking` set to `banners`, so the designation block, statement
and warning print at the bottom right of the title page.

`report_edr.md`, `report_ddr.md` and `report_feasibility_study.md` are the same report as each
type with `marking` set to `banners`: the title page prints ENGINEERING
DOCUMENTATION REPORT NO., DESIGN DOCUMENTATION REPORT NO. or FEASIBILITY STUDY
NO., then 30 Percent EDR, 30 Percent DDR or 30 Percent Feasibility Study, and
the running header ends 30% EDR, 30% DDR or 30% FEASIBILITY STUDY.

`report_phase_1a.md` is a Phase 1A report with a report number and a design stage
filled in, neither of which prints: the location lines stand alone at the top
right, Phase 1A Report prints under the project name, Prepared By: US Army
Corps of Engineers, Portland District prints above the date, and the running
header ends PHASE 1A.

`report_executive_summary_levels.md` puts Heading 2s and a Heading 3 in the executive
summary: under 2. RECOMMENDED PLAN they print 2.1, 2.1.1 and 2.2 in bold as
typed, and the next Heading 1 prints 3.

## usaf_biography

Fixtures and a render helper for the `usaf_biography` quill.

```sh
# render a fixture to PDF (run from the repo root)
node design/usaf_biography/render_fixture.mjs design/usaf_biography/fixtures/wrapping.md /tmp/bio.pdf

# with no fixture, renders the document the schema seeds
node design/usaf_biography/render_fixture.mjs /tmp/seed.pdf
```

`minimal.md` is a civilian name and nothing else, so the page is the
identification line alone. `civilian.md` fills joint assignments and
promotions that must stay off the page, and prints CAREER CHRONOLOGY, the
earlier paragraphs, and a deployment. `enlisted.md` is the promotion dates
in Associated Press style, including a frocked rank with no date, a flight
block, and a joint assignment that must stay off the page. `cmsaf.md` prints
the singular heading EFFECTIVE DATE OF PROMOTION. `wrapping.md` is a general
officer with every section filled, a deployment note that holds two
parentheticals, and enough sections that the text continues at full width
under the photograph, which it draws from `photo.jpg` beside it. `civilian.md` prints the blank frame.

## usaf_memo

A check that `#show: mainmatter` and `#mainmatter[…]` typeset the same
memorandum. The show rule is handed the closing sections along with the body,
and `split-closing` is what keeps them out of the body's rebuild pass; the
plates call the function form, so `quillmark check` never exercises the show rule.

```sh
# run from the repo root; needs a typst binary
node design/usaf_memo/check_closing_sections.mjs
TYPST=/path/to/typst node design/usaf_memo/check_closing_sections.mjs
```

The fixtures compile the package straight out of `quills/`, so there is no
package cache to populate. `closing_sections.typ` holds the memorandum; each
`_*.typ` beside it writes that same memorandum in one of the shapes a closing
section reaches the show rule in, against a `_function.typ` baseline.

A second check: a backmatter section that leaves a page must say so on the page
it leaves, per AFH 33-337. The note is due only across the narrow band of body
lengths where the section above stays behind and the section itself moves, so
the check sweeps each combination of attachments, `cc:` and `DISTRIBUTION:`
across that band rather than asserting on one fixture — one body length sits on
a side of the band and passes either way. `quillmark check` renders each plate
once and cannot see it.

```sh
# run from the repo root; needs a typst binary and pymupdf
python3 design/usaf_memo/check_continuation_note.py
TYPST=/path/to/typst python3 design/usaf_memo/check_continuation_note.py
```

A third: a table under a subparagraph hangs under that subparagraph's text, and
a table that ends the body keeps the signature block off a page of its own. The
check reads the table's left rule against the text it hangs under, beside a
label wider than the next letter's, and sweeps a table of multi-line rows
across a page of body lengths in USAF and DAF style.

```sh
# run from the repo root; needs a typst binary and pymupdf
python3 design/usaf_memo/check_table_signature.py
TYPST=/path/to/typst python3 design/usaf_memo/check_table_signature.py
```

A render helper and fixtures for `usaf_memo@0.4.0`'s signers. `signers_1.md`
through `signers_4.md` hold the same memorandum signed by one to four people,
the second carrying an authority line, so a row whose name lines must stay level
across a closing line is in every fixture past the first. `signers_1.md` renders
identically to the same memorandum on `usaf_memo@0.3.0`. `signature_tail.md`
ends on an 18-line paragraph that fills page 1 to its last line: its last two
lines start page 2 above the signature block.

```sh
# run from the repo root; .png writes one image per page, anything else a PDF
node design/usaf_memo/render_fixture.mjs design/usaf_memo/fixtures/signers_4.md /tmp/s4.png 2026-10-15
```

`indorsement_extras.md` is a `usaf_memo@0.4.0` memorandum with a coordinating
indorsement that adds an attachment and a `cc:`. The helper renders each fixture
against the version its `$quill` names.

```sh
node design/usaf_memo/render_fixture.mjs design/usaf_memo/fixtures/indorsement_extras.md /tmp/indorsement_extras.png
```

`levels.md` is a `usaf_memo@0.4.0` memorandum that nests one paragraph through
all eight levels AFH 33-337 names, with subparagraphs under `b.` and under a
two-digit paragraph, whose text starts at another place than under `a.` and
under a one-digit one. It runs to four pages, so each continuation page shows
its first line four lines below the page number.

```sh
node design/usaf_memo/render_fixture.mjs design/usaf_memo/fixtures/levels.md /tmp/levels.png 2026-12-19
```

`body_blocks.md` is a `usaf_memo@0.4.0` memorandum with a display equation and a code block between paragraphs and inside a bullet. Neither takes a number or letter, and those in the bullet hang under its text.

```sh
node design/usaf_memo/render_fixture.mjs design/usaf_memo/fixtures/body_blocks.md /tmp/body_blocks.png 2026-12-23
```

`check_signature_company.mjs` sweeps `usaf_memo@0.4.0` bodies across two pages of lengths, ending on paragraphs, tables, bullets and a block quote, with one and four signers and with an indorsement. It fails when a signature block is alone on its page or a render does not converge.

```sh
# run from the repo root; needs pdftotext
node design/usaf_memo/check_signature_company.mjs
```

`check_signer_rows.mjs` sweeps a `usaf_memo@0.4.0` body with three and four signers across the first page break. It fails when the signers' two rows land on different pages or a render does not converge.

```sh
# run from the repo root; needs pdftotext
node design/usaf_memo/check_signer_rows.mjs
```

## usaf_envelope

Fixtures, a render helper, and a layout check for the `usaf_envelope` quill.

```sh
# render a fixture to PDF (run from the repo root)
node design/usaf_envelope/render_fixture.mjs design/usaf_envelope/fixtures/example.md /tmp/envelope.pdf

# with no fixture, renders the document the schema seeds
node design/usaf_envelope/render_fixture.mjs /tmp/seed.pdf

# measure the rendered PDF against AFH 33-337 chapter 22 (`seed` in place of a fixture)
python3 design/usaf_envelope/validate_envelope.py design/usaf_envelope/fixtures/example.md /tmp/envelope.pdf
```

`validate_envelope.py` needs `pymupdf` and `pyyaml`.

`quillmark check` renders the seed and the example and never reads where a line
sits. The check reads the OCR read area, the barcode clear area, the two-line
gap under the return address, and that a line does not land on another.

- `example.md`: the filled number-10, attention line over an office symbol.
- `five-line.md`: all five delivery lines, with NON-MACHINEABLE above them.
- `international.md`: a country on its own last line, and no OFFICIAL BUSINESS.
- `long-line.md`: a return line cut off before the postage, and a delivery
  line long enough that the block shifts left and stops half an inch from the
  right edge.
- `overflow-return.md`, `overflow-delivery.md`: the lines from the review that
  wrapped onto the line below. Each stays one line and is cut off at its margin.
- `hyphenated.md`: the same cutoff where the line is full of hyphens, which is
  where a line breaker would otherwise split it.
- `six-lines.md`: all six delivery fields filled. Five lines print, and the
  country is the last. The account line is the one that does not print.
- `flat.md`: a 9x12, with the address still in the bottom 2 3/4 inches.
- `booklet.md`: a 6x9. `catalog.md`: a 10x13. The address stays in that same band.
- `monarch.md`: four return lines and NON-MACHINEABLE on the short envelope.
- `lowercase.md`: mixed-case typing, which prints in capitals.

## usaf_letter

Fixtures and a layout check for the `usaf_letter` quill.

```sh
# render a fixture to PDF (run from the repo root)
node design/usaf_letter/render_fixture.mjs design/usaf_letter/fixtures/maximal.md /tmp/max.pdf

# with no fixture, renders the document the schema seeds
node design/usaf_letter/render_fixture.mjs /tmp/seed.pdf

# check the rendered PDF against AFH 33-337's line offsets
python3 design/usaf_letter/validate_letter.py design/usaf_letter/fixtures/maximal.md /tmp/max.pdf
```

`validate_letter.py` needs `pymupdf` and `pyyaml`.

AFH 33-337 places every element of a personal letter a stated number of lines
below the one before it, and `quillmark check` renders the seed without reading a
single one of those offsets. The check reads them off the rendered baselines, in
lines rather than points: the line is the stride of the sender's address block,
a run of consecutive single-spaced lines, so a letter set at another
`font_size` measures the same integers.

`minimal.md` is a one-page letter carrying one attachment and one courtesy
copy, so every offset from the date to the `cc:` element is on one page and
comparable; `maximal.md` carries a CUI banner, a seal subtitle, a tag line, and
two of each listed element, and runs onto a second page, which is where the
page numbering is exercised — the first page of a letter is never numbered.

The letter package's `config.typ`, `utils.typ` and `primitives.typ` are
`usaf_memo@0.3.0`'s, byte for byte: the letterhead, the signature block, and
the attachment and `cc:` elements with their continuation note are one
implementation across the two documents. Syncing them is a copy, and a
divergence shows here:

```sh
for f in config utils primitives; do
  cmp quills/usaf_memo/0.3.0/packages/tonguetoquill-usaf-memo/src/$f.typ \
      quills/usaf_letter/0.1.0/packages/tonguetoquill-usaf-letter/src/$f.typ
done
```

## usaf_paper

Fixtures and a render helper for the `usaf_paper` quill.

```sh
# render a fixture to PDF (run from the repo root)
node design/usaf_paper/render_fixture.mjs design/usaf_paper/fixtures/cui.md /tmp/cui.pdf

# with no fixture, renders the document the schema seeds
node design/usaf_paper/render_fixture.mjs /tmp/seed.pdf
```

`quillmark check` renders the one-page example and the templates, none of which
wraps a subject, leaves a page, or carries a banner. The fixtures, by what each
reaches that the others do not:

- `long_subject.md`: a point paper whose subject wraps, centered, to a second
  line under ON.
- `no_subject.md`: a blank subject, which prints the title alone without ON,
  and a blank date beside a filled identification line, which leaves the
  fillable date field.
- `multipage_background.md`: a background paper of numbered paragraphs four
  levels deep, `1.` to `(a)`, each wrapping to the left margin, that runs onto
  a second page: the page number prints from page 2 and the identification
  line on page 1 only.
- `cui.md`: CUI banners with a dissemination control, and the CUI block over
  the identification line on page 1; the identification line is the
  Chapter 16 sample's.
- `secret.md`: SECRET banners, which move the identification line up to one
  inch from the bottom.

## dd2875

`naming.json` gives each field of the published DD Form 2875 its name, title,
description and example, and `source.json` records the file quillify read.
quillify 0.8.0 built the quill from the two as one flat list of fields.
`quills/dd2875/0.1.0/` groups that list into the form's parts by hand, in
`Quill.yaml` and in each `schema_field` of `Form.yaml`, and makes one choice of
the three citizenship boxes and one of the three designation boxes, so a
rebuild needs both again.
