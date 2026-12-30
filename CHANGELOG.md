# Changelog

## Unreleased

- **`af4141@0.2.0`, `daf1206@0.2.0` and `daf4392@0.2.0` fill the official forms.** Each is the published form's own pages with a live form field in every box, so the PDF stays fillable, and they export no Word file. The `af-form-4141`, `daf-form-1206` and `daf-form-4392` templates move to them. A document pinned to `@0.1` opens and prints as before. One that names a form with no version takes the new one, which keeps but does not print the parts it holds in another place: rows, bullets and an emergency contact move by hand. Values print in Helvetica, and dates as 2026-06-01.

- **`classic_resume@0.3.0` prints a section's heading only over content, and limits its text size, margins and columns.** A section with no text and no filled-in entries prints nothing, where it printed its heading alone. Text size runs from 8 to 14 points, margins from 0.25 to 1.5 inches, and columns from 1 to 4. The version changes in place, so a resume on `@0.3` that holds a value outside those limits still opens but does not render: its error, `validation::out_of_range`, names the field and the limit. `columns: 0`, which printed as one column, is outside them too. Every other resume with content in each section prints as before.

- **`dd2875` 0.1.0 is the published DD Form 2875, System Authorization Access Request (May 2022, updated 20250718), filled where the form puts its fields.** quillify 0.8.0 built it: an AcroForm quill whose three pages are the form's own, redrawn, with 78 boxes stamped from 70 fields and its seven signature boxes left to sign. The classification prints at the top and bottom of pages 1 and 2, and block 20 repeats block 1's name. The fields stand in sections that follow the form: Request, Part I for the requester, Part II for the access requested and its endorsement, Part III for the clearance, and Part IV for the account and its processing. Citizenship and designation of person are each one choice.

- **`af4141@0.2.0` holds its record in one table of up to 37 rows.** The first 16 print on page 1 and the rest on the reverse, where `@0.1` added a card for each row.

- **`daf1206@0.2.0` takes the accomplishments in two fields, one for each page.** Each performance statement stands on its own line. The box prints plain text, so a bullet or a category heading prints as typed, with no bold.

- **`daf4392@0.2.0` is the whole form.** Page 1 is there, with the briefing guide's 11 items to mark and the unit's own briefing items, and both signature boxes take a digital signature. The itinerary is one table of up to 8 rows, where `@0.1` had 10 cards. Flight numbers go in Notes, and the emergency contact in the open box at the foot of page 2.

- **Draft `afto244@0.0.1` is the AFTO Form 244, the Industrial/Support Equipment Record.** It is the fold-over booklet: sections III and IV print on the left of sheet 1, sections I and II on the right, and section V on sheet 2. The editor follows the sections in order, I through V. Block 7 is the period the record covers, one date through the other, and blocks 8, 11 and 12 stay open fields titled with the block number alone. A date is a date. The PDF keeps live form fields. The example is made up: an equipment name, a technical order, an NSN, employee numbers and initials.

- **The SYM-BOL column on `afto244@0.0.1` is a choice of X, /, or -.** It prints in black in that row's symbol box. A blank choice prints no mark.

- **`afto244@0.0.1` shrinks a value to fit its box, and warns when it cannot.** A time such as 10:30, a set of initials or a job control number prints whole. A value too long for its box, or one that fits only below 6 points, warns on its field.

- **A draft DAF Form 1800 quill is added.** `daf1800@0.0.1` fills the Operator's Inspection Guide and Trouble Report (DAFI 24-302). The sheets stay in the fold-over order: page 3 of 3 beside page 1 of 3, then page 2 of 3. The fields follow the way an operator fills the form: the header, the 39 items to be checked, the daily sign-offs for days 1 through 31, the monthly checks, and the discrepancy and maintenance report. The monthly dates are dates. The report's date boxes are narrow, so each takes a date as typed, and a short one such as 26 Feb prints larger. The header date stays Month/Year, which is what that box asks for. Each row's status code is one choice of CT, CP, DP, DM, W or N. The signature line stays a signature field. The example leaves every box blank.

- **`af717@0.0.1` fills AF Form 717, the Performance Objectives and Feedback Form that AFI 36-2406 prescribes for formal feedback at every grade.** It prints the official form (20260811 edition) with every block fillable: the header, fitness and CFT, the MPA and ALQ self assessment with one proficiency level per quality, the rater assessment, Getting to Know You and Ratee Expectations. The PDF keeps live form fields, with the ratee and rater signature boxes left for a digital signature. It is a draft, and the `af-form-717` template starts an initial feedback on it.

- **Fields named by abbreviations or run-together keys carry their own titles.** An editor that labels a field by its key showed `Afsc`, `Majcom fldcom foa or dru` and `Dept flight num`; each now has a `title` it shows instead: `AFSC` and the commissioning and adjusted year groups in `cyber_career_plan@0.1.0`, the nominee, unit and commander fields in `daf1206@0.1.0`, the flight numbers in `daf4392@0.1.0`, the commander's authentication and the remarks column in `af4141@0.1.0`, `PAS code` and `RDP date` in `medal_citation@0.1.0`, `Courtesy copies` in every `usaf_memo` and in `usaf_letter@0.1.0`, and `POC` in `usaf_memo@0.3.0` to `@0.4.1`, `usaf_letter@0.1.0` and every `usaf_paper`. Nothing prints differently.

## v0.51.0 - 2026-12-29

- **Every quill needs Quillmark 0.156, and calls its first card `document:`.** Each version's `Quill.yaml` declares `document:` under `schema:`, where it declared `main:`, and `requires: ">=0.156"`, so an older host refuses the quill by name. Released versions change in place, with no new version: a document a host stored on Quillmark 0.154 or older opens and prints as before, but for the `usaf_memo` changes below. An address in an error or a link reads `document.subject`, where it read `main.subject`. A save writes a newer storage version than 0.153 did, which a host on `@quillmark/wasm` 0.154 or older cannot open: upgrade every reader of a store before any writer.

- **The templates are in Quillmark's new file form.** A title and each card stand on a `#` line, `# document :: Talking Paper` or `# experience :: Experience`, over a `~~~yaml` block of fields. A Markdown file in the older form, with `~~~card-yaml` or `$kind` in a block, does not open on 0.156: convert it once with the script in Quillmark's [0.154 to 0.155 guide](https://github.com/birdorbs/quillmark/blob/main/docs/migrations/0.154-to-0.155.md). A host on Quillmark 0.155 or older cannot take the new templates: it refuses the file or loses its title. Every template prints as before. The USAF Memo's Editor tip on indorsements names the editor's # Indorsement button, where it named Add Card.

- **A blank title prints nothing, in every quill.** Quillmark 0.156 never prints a title's default. `classic_resume@0.3.0` and `usaf_paper@0.2.0` are new versions that hold their titles in the document's own title, with no default, and otherwise print as the versions before them, less the text under a heading that the next entry names. A new resume section starts with its usual heading written in, and clearing it hides it. A new paper has no kind of paper until someone types it, and one without it leaves out ON as well. The Classic Resume template pins `@0.3`, the five paper templates pin `@0.2`, and all six write their titles out and print as before.

- **`classic_resume@0.3.0` takes text under the heading on Summary and Other section alone.** Experience, Education, Skills, Projects and Certifications hold their entries and nothing else, where a resume on `@0.1` or `@0.2` can print a paragraph above them. A resume moved from those versions keeps such a paragraph and does not print it, and its render warns `validation::body_disabled`. Move the text to the entry's details or to a Summary.

- **Resumes and papers saved on the older versions keep their titles.** `classic_resume@0.1.0` and `@0.2.0`, and `usaf_paper@0.1.0` and `@0.1.1`, still declare the usual heading or Talking Paper as a default, which 0.156 reads for one purpose: a document stored by Quillmark 0.154 or older that never set a title is given it. A title cleared on purpose stays blank. A host must call `quill.conform(doc)` with the document's own version before it stores the document again or moves it to `classic_resume@0.3` or `usaf_paper@0.2`, or the title is lost. A document naming `classic_resume` or `usaf_paper` with no version now opens on the new one: conform it with `classic_resume@0.2.0` or `usaf_paper@0.1.1` first. A new section on the older resumes starts with its heading written in too.

- **`cyber_career_plan@0.1.0` keeps its spacing on Quillmark 0.154 and later.** Those releases print a blank name and three spaces the chart had set as nothing, which moved the page down and widened the record's rows until one could wrap. The chart prints as it did. Its Word export warns `docx::font_weight_flattened`, since Word holds a regular and a bold of its face and the chart uses weights between.

- **The quiver checks against `@quillmark/wasm` 0.156.0, with the `quillmark` CLI 0.213.0 and `@quillmark/quiver` 0.45.0.** The deployed site runs on the same versions.

- **`usaf_memo@0.4.2` and `@0.4.3` fold into `usaf_memo@0.4.0` and `@0.4.1`.** Both versions now carry what the two added: attachments, a `cc:` and a role on indorsements, numbering to the eighth level, and continuation pages that start four lines below the page number. The two patch directories are gone. A document naming `usaf_memo@0.4`, `@0.4.0` or `@0.4.1` opens, and one naming `@0.4.2` or `@0.4.3` does not resolve: change its `$quill` to `usaf_memo@0.4`. A document naming `@0.4.0` or `@0.4.1` can break its pages earlier than before.

- **`usaf_memo@0.4.0` and `@0.4.1` print a display equation or code block without a paragraph number.** Each took a number or letter of its own on the line above it, which moved the numbers of the paragraphs after it. It now prints unnumbered between them, and under its subparagraph's text inside a bullet.

- **The Rebuttal and Appointment Letter templates show their writing guidance.** It sat in Markdown comments, which a document drops when it is read, so nobody saw it. It is now in each template's Editor tips. The Formal Trip Report and USAF Personal Letter templates lose the same kind of comment, which repeated their sample text and field help. The pages print as before.

## v0.50.0 - 2026-12-22

- **An official Air Force biography quill is added.** `usaf_biography@0.0.1` typesets the AFH 33-337 official biography in Liberation Sans, the Arial-metric face. Every page carries the official biography banner and footer rule. The identification line prints in bold blue capitals at 13 points on the left margin, section headings are 11 points, and the body is 9 points on a 12.6-point line, all inside a one-inch margin. Status chooses the page: an officer or enlisted biography prints a rank and ASSIGNMENTS, and a civilian biography prints no rank and CAREER CHRONOLOGY. Joint assignments print only for an officer. Effective dates of promotion print only for an officer or an enlisted member, in Associated Press style, and the Chief Master Sergeant of the Air Force uses the singular heading. A section with nothing filled in does not print. The official photograph is an image field: a PNG or JPEG fills a 3.2 by 4 inch frame flush with the right margin and level with the first line of the narrative, and the text wraps beside it. With no picture attached the frame prints as a blank hairline box for public affairs to fill, or leaves the text at full width when turned off. The USAF Official Biography template pins `@0.0`. The quill is a `0.0.x` draft, packed only with `--drafts`. Contributed by [@nickmarshall3258](https://github.com/nickmarshall3258).

- **`usaf_memo@0.4.3` numbers paragraphs as AFH 33-337 does to the eighth level, and starts a continuation page four lines below its page number.** A sixth-level paragraph takes an underlined letter, where it took an underlined number. A seventh reads `[1]` and an eighth `[a]`, where a memorandum nested past the sixth level failed to compile; a deeper one repeats `[a]`. A continuation page's first line sits on the fourth line below the page number, where it sat at the one-inch margin, half an inch below the number, so each continuation page holds a line or two less and a long memorandum can break its pages earlier. In a Word export the first nine levels count in Word's own numbering, which has nine, and a deeper paragraph keeps its label as text. Documents pinned to `usaf_memo@0.4` take the new version: a one-page memorandum with no paragraph past the fifth level prints as before.

- **The quiver checks against `@quillmark/wasm` 0.153.0, with the `quillmark` CLI 0.206.0, and its app takes a picture.** An image field, such as the biography's photograph, has a picker for a PNG or JPEG with alt text beside it, and the preview, Download PDF and Download Word draw the picture. The deployed site keeps a picture until its page is reloaded, as it keeps the rest of a document. 0.153 saves a document under a newer storage version, which a host on an earlier `@quillmark/wasm` cannot open: upgrade every reader of a store before any writer. Every quill prints as before.

## v0.49.0 - 2026-12-17

- **`usaf_memo@0.4.2` indorsements take attachments, a `cc:` and a role.** Attachments and courtesy copies print below the endorser's signature block. Role sets the decision wording: coordinating prints Concur/Nonconcur and approving prints Approve/Disapprove. Left blank, the last indorsement approves and earlier ones coordinate, as before. The card is now titled Indorsement, and Memo For's help explains IN TURN. Documents pinned to `usaf_memo@0.4` take the new version and print as before.

- **`usaf_memo@0.4.0` and `@0.4.1` read better with a screen reader.** The PDF takes the subject as its title, or Memorandum when the subject is blank, the letterhead seal carries alt text naming the Department of War or Department of Defense seal, and each signature field's tooltip says Signature, Signature of signer 2 and so on, or Indorsement signature, where it read the signature block's help text. The pages print as before.

- **The quiver checks against `@quillmark/wasm` 0.151.0, with the `quillmark` CLI 0.205.0 and `@quillmark/quiver` 0.44.0.** The CLI that was quillkit is now `quillmark` on npm, so `npm test` and `npm run build` run `quillmark check` and `quillmark build`, and the engine is `@quillmark/wasm`: a host installs `@airmark/quiver @quillmark/quiver @quillmark/wasm` and imports `Engine` and `init` from `@quillmark/wasm`. A Word export now leaves a fractional spacing such as `v(1fr)` out where it froze its height, so `usace_report@0.0.1`'s page 2 runs on after the text where Word held the gap, and `cyber_career_plan@0.1.0`'s Word export no longer warns `docx::ink_dropped` or `docx::shape_dropped`. The PDFs print as before.

- **The deployed site is the Quillmark App.** Studio is now the app the CLI serves: `npm run dev` runs `quillmark serve --watch`, which reloads the page on every save, and the Pages and Vercel deploys open each quill on its example under a head named Airmark Quiver, with a GitHub link to this repository. `app.yaml` names the site and keeps the author's controls (**Examples**, **Edit source** and the wasm stamp) on the deployed page.

## v0.48.1 - 2026-12-03

- **`usaf_memo@0.4.1`, `army_memo@0.1.1` and `usaf_paper@0.1.1` are back.** v0.48.0 removed them, though v0.46.0 and v0.47.0 had shipped them, so a document naming one of them did not resolve; it opens again. Each prints as it did in v0.47.0, with its running page number tagged as a page number like `@0.4.0` and `@0.1.0`. A document naming `@0.4`, `@0.1` or no version takes the patch version again, as it did before v0.48.0.

- **`usace_report@0.0.1` prints its lists, tables and equations as it did before v0.48.0, and keeps their PDF/UA-1 tags.** v0.48.0 moved them: an appendix's tables sat at the left margin and its numbered items lost the space between them and their indents, a memo's tables and equations sat lower, a caption sat further from its table or equation in a report and an appendix, and nested items and roman numerals sat a little off. Each is back where it was. A table that outgrows a page now breaks across pages with its rows intact, where it ran off the page. Two things still differ from before v0.48.0: an item's text wraps under its own first line rather than back to the margin, and the items of one list start their text at one column, set by the list's widest number, so the text of i) lines up with ii) and of 1) with 10).

## v0.48.0 - 2026-12-02

- **The quiver checks against `quillmark` 0.146.0, with quillkit 0.35.0 and `@quillmark/quiver` 0.42.0.** A card kind takes body prose only where it declares `body:`, so the `body: { enabled: false }` blocks in `af4141@0.1.0`, `afmc_moa@0.0.1`, `classic_resume@0.1.0` and `@0.2.0`, `daf4392@0.1.0`, `medal_citation@0.1.0` and `usaf_envelope@0.0.1` are gone, and those kinds still take no body. `Quiver.yaml` is gone too, with its export: a host resolves `@airmark/quiver/package.json` to find the quills, and `npm run dev` runs `quillkit studio`. A built quiver is format 4, which a host reads with `@quillmark/quiver` 0.42 or later.

- **`usace_report@0.0.1` tags its numbered lists and tables for PDF/UA-1.** A numbered list is Typst's own list, numbered 1), a), i) by level as before, and a table's caption sits above it outside the table, so the example exports PDF/UA-1, and its Word export no longer warns `docx::ink_dropped`. The pages print as before.

- **`classic_resume@0.1.0` and `@0.2.0` declare `body:` on each section card that carries prose.** Quillmark 0.146 gives a card kind a body only where it declares one, and these cards relied on the old default, so they keep their bullets.

- **`usaf_memo@0.4.1`, `army_memo@0.1.1` and `usaf_paper@0.1.1` fold into `usaf_memo@0.4.0`, `army_memo@0.1.0` and `usaf_paper@0.1.0`.** Their Word paragraph numbering, dashes and hints now ship under the version the web app already pins, and the three patch directories are gone; their schemas were the same. A document naming `@0.4`, `@0.1` or the full `0.4.0` or `0.1.0` opens as before; one naming `@0.4.1` or `@0.1.1` does not resolve.

- **Each quill tags its running page number as a page number.** `usaf_memo@0.4.0`, `usaf_paper@0.1.0`, `army_memo@0.1.0`, `classic_resume@0.2.0`, `usaf_letter@0.1.0` and `usace_report@0.0.1` wrap the number in `pdf.artifact(kind: "page-number", ..)`, so the PDF marks it as a page number and a Word export writes it as a live `PAGE` field without inferring it from how it is spelt. The pages print as before.

## v0.47.0 - 2026-11-29

- **`classic_resume@0.1.0` and `@0.2.0` load under Quillmark 0.142.** The education entry's `details` field spells its schema out, where it merged it from the experience entry's with `<<`, which YAML 1.2 reads as an ordinary key. Both versions load the schema they loaded before, in place, with no new version.

- **`cyber_career_plan@0.1.0` names each IDE and SDE look in full.** The eligibility windows read IDE 1st Look, IDE 2nd Look, IDE 3rd Look and IDE Last Look, and the same for SDE, where they read IDE 1st, 2nd, 3rd and final. On a wide timeline each name breaks after IDE or SDE to fit its year. Every document saved against the quill opens as before.

- **`cyber_career_plan@0.1.0` puts Cyber 200 at 6 to 8 years of service.** The chart marks Cyber 200 at YG+6, where it marked YG+3, and a chart whose timeline starts past YG+6 with Cyber 200 unticked lists it before the window as due at YG+8. A chart that ticks Cyber 200 prints it struck at YG+6. Every document saved against the quill opens as before.

- **The resume template's sample links point at `github.com/birdorbs`.** The `classic_resume` example values and `templates/classic_resume.md` name the Quillmark repository at its new GitHub organization, where they named `borb-sh`. The resumes print as before but for that link.

- **The package carries its license.** `LICENSE` holds the Apache License 2.0 text the package declares, and the repository's `CONTRIBUTING.md` says how a contribution is licensed. The quills print as before.

- **The three USACE drafts are one quill, `usace_report@0.0.1`.** Its Document field chooses a Technical Memorandum, a Report or a Report Appendix, and each prints as `usace_tech_memo@0.0.1`, `usace_major_report@0.0.1` and `usace_report_appendix@0.0.1` printed it: a Report is an MMR, MRR, EDR, DDR, Feasibility Study or Phase 1A report by its report type, and a Report Appendix is a standardized or Feasibility Study appendix by its appendix type. A new document is a Report. Those three quills are gone, and a document that names one needs `$quill: usace_report@0.0` and its fields moved under `document`: `value` names the document, and the memo's `memo` and `front_matter` become `memo` and `memo_front_matter`, the report's `report` and `front_matter` become `report` and `report_front_matter`, and the appendix's `appendix` stays `appendix`. `cui` stays where it was. The USACE templates write the new shape and render as before.

## v0.46.0 - 2026-11-21

- **`usaf_memo@0.4.1`, `army_memo@0.1.1` and `usaf_paper@0.1.1` take Quillmark's Word hints from the plate.** Each package has a `hints` argument (`frontmatter` in the Air Force memo, `mainmatter` in the Army memo, `paper` in the paper) that the plate sets to `qm.hints`, where each package carried its own copy of Quillmark's `hints.typ`. A package used without Quillmark leaves it out and marks nothing. The PDF and the Word file come out as before.

- **Every quill declares its cards in one `schema:` block, and needs Quillmark 0.140.** `main` and each card kind sit side by side under `schema:`, where `main:` and `card_kinds:` were top-level sections. Released versions change in place, with no new version: documents name their kinds as before and every quill renders as before.

- **`usaf_paper@0.1.1` numbers its paragraphs live in Word.** A background or position paper exported to Word numbers its paragraphs and subparagraphs with Word's own multilevel list, one paragraph style per level named Paper Paragraph 1 to 9, where each paragraph showed its number twice, once from Word and once as typed text ("1. 1. State the purpose"). The levels print 1., a., (1) and (a), as in the PDF, and Tab and Shift+Tab move a paragraph between them. A numbered list that starts past 1 after other text keeps its numbers as typed text. The PDF prints as before. Documents pinned to `usaf_paper@0.1` take the new version.

- **`usaf_paper@0.1.1` keeps its dashes in Word.** A bulleted list in a paper exported to Word prints -, --, and so on, one more per level, as in the PDF, where each item carried a bullet. The PDF prints as before.

- **`classic_resume@0.2.0` keeps its square bullets in Word.** A list in a resume exported to Word prints ■ as its bullet, the square the PDF draws, where each item carried a round bullet. The PDF prints as before.

- **`usaf_memo@0.4.1` and `army_memo@0.1.1` number their paragraphs live in Word.** A memo exported to Word numbers its paragraphs and subparagraphs with Word's own multilevel list, one paragraph style per level named Memo Paragraph 1 to 9, where the numbers were typed text. Tab and Shift+Tab move a paragraph between levels, and the numbers follow an added, removed or moved paragraph. Each indorsement's paragraphs restart at 1. In the DAF style, a top-level paragraph is a level that counts but prints no number. The PDF prints as before. Documents pinned to `usaf_memo@0.4` or `army_memo@0.1` take the new version.

- **`usaf_memo@0.4.1` names Copperplate Gothic Bold for its letterhead in Word.** A memo exported to Word sets the letterhead in Copperplate Gothic Bold, which Office ships, and keeps Copperplate CC as the font's alternate name, with Quillmark versions that read the quill's font hint. The PDF prints as before.

- **`usaf_memo@0.4.0` keeps every signer on one page.** With three or four signers the block prints in two rows, and the first row now moves to the next page with the second when the second does not fit, so the most senior signer never starts a page alone, as AFH 33-337 requires. A memo whose signers already shared a page prints as before.

- **`cyber_career_plan@0.1.0` lists CCMD under Staff & functional.** An officer who served at a Combatant Command ticks CCMD, after Joint Staff, and names the command in its detail, for example USCYBERCOM or USSTRATCOM. A chart that doesn't tick it prints CCMD as an open box beside the other staff tours; every document saved against the quill opens and renders as before.

## v0.45.1 - 2026-11-14

- **The USSF template's letterhead reads `Space Delta X`.** It read `Space Delta [X]`, and a bracket in a field is respelled `\[X\]` the first time the document is saved.

## v0.45.0 - 2026-11-14

- **Every quill declares `shape` where it declared `multiline`, and needs Quillmark 0.138.** A `text` field of several lines is `shape: lines` and a `richtext` field that holds lists or headings is `shape: blocks`; nothing a document holds changes. Quillmark 0.138 prints a newline inside a paragraph as a line break, so a paragraph wrapped across source lines in a document prints its wraps until the lines are joined.

- **`usaf_memo@0.4.0` takes its lists of lines as rich text lines.** Memo For, From, the letterhead, cc, Distribution and every signature block, the memo's own, each additional signer's and each indorsement's, are one `richtext` field of `shape: lines`, where each was a list of lines. Each line of the field prints as one line: Enter and Shift+Enter both start a new one, and a blank line prints nothing. A line that opens like a list item or a heading, such as `1. Alpha`, prints as typed. A document that writes one of these as a list needs it written as text, one line each. References and attachments stay lists, one entry each. The `usaf_memo` templates write the new shape and render as before.

- **`usaf_memo@0.4.0` takes its own signature block, and anyone else who signs under Additional.** `addressing.signature_block` and `addressing.authority_line` are the memo's own signer, as `usaf_memo@0.3.0` had them, and `additional.additional_signers` lists up to three more, each with a `signature_block` and an optional `authority_line`. A memo with nobody added prints as before. With more, everyone prints in pairs, most junior first, starting with the memo's own signature block. `signers` is gone: a document that writes it needs its first entry moved to `addressing` and the rest to `additional.additional_signers`. The `usaf_memo` templates write their signer this way and render as before.

- **An Air Force envelope quill is added.** `usaf_envelope@0.0.1` typesets the face of an official envelope from AFH 33-337 chapter 22. The return address prints in capitals in the upper left, and OFFICIAL BUSINESS two lines below it unless the writer turns that off. The delivery address prints in 12-point Courier, blocked left near the middle of the barcode reader's area, and it is at most five lines: an optional account or mail stop, an optional attention line, the office symbol or the recipient, the street or post office box, and the city, state, and ZIP+4. A country prints alone as the last of those five; when every line above it is filled too, the account or mail stop does not print. A line longer than its area is cut off at the margin instead of wrapping onto the line below. The upper right stays clear for postage and the lower right stays clear for the barcode. `envelope.size` is a number-10, a monarch, a 6x9, a 9x12, or a 10x13, long edge across, and a number-10 is what a new document prints. Non-machineable prints NON-MACHINEABLE above the address when the sealed envelope is thicker than 1/4 inch. It is a `0.0.x` draft, packed only with `--drafts`. The USAF Envelope template pins `@0.0`.

- **`usaf_memo@0.4.0` never leaves a signature block alone on a page.** When the body's last paragraph, table or block quote ends at the foot of a page, its last two lines, or a table's last row, now move to the next page with the signature block, as AFH 33-337 requires. This holds for the memo's own signature block and for each indorsement's. Before, the signature block could start the next page alone.

## v0.44.0 - 2026-11-11

- **`usaf_memo@0.4.0` takes up to four signers.** `signers` replaces
  `signature_block` and `authority_line`: each signer has their own
  `signature_block` and an optional `authority_line`. One signer prints as
  `usaf_memo@0.3.0` printed its signature block. Two or more print in pairs,
  most junior first: the junior at the left margin and the senior at 4.5
  inches, with a second pair on a new row and, with three, the most senior
  alone on the last row. Each signer gets their own digital signature field,
  `Signature` for the first and `Signature_2` through `Signature_4` after it.
  Documents pinned to `usaf_memo@0.3` render as before.

- **`usaf_memo@0.4.0` nests its fields under their groups.** A document
  writes the memo's fields under `addressing`, `letterhead`, `classification`
  and `additional`, and an indorsement's under `addressing` and
  `additional`, where `usaf_memo@0.3.0` took them flat. `classification` is
  `classification.level`, beside `classification.dissemination`.

- **`usaf_memo@0.4.0` shows links as links.** A Markdown link prints underlined in Word's hyperlink blue and stays clickable in the PDF.

- **`usaf_memo@0.2.0` and `usaf_memo@0.3.0` show links as links.** A Markdown link prints underlined in Word's hyperlink blue and stays clickable in the PDF, where it printed as plain text.

- **The `usaf_memo` templates use `usaf_memo@0.4`.** `usaf-default`,
  `ussf-default`, `trip-report`, `rebuttal` and `appointment-letter` write
  their fields under the 0.4 groups and their signer under `signers`. Each
  renders as it did on `usaf_memo@0.3`.

- **Every classic_resume text field takes Markdown, so any of them can hold a link.** `classic_resume@0.2.0` makes each field that was `text` a one-line `richtext`: the name, contacts, section titles, and every entry, project and skill field. `[Acme](https://acme.example)` prints as a live link and `*…*` or `**…**` style it; links print like the text around them. The PDF's title and author take the name's text without its formatting, and contacts and project links still become links on their own. Documents pinned to `@0.1` keep rendering on 0.1.0; the Classic Resume template now pins `@0.2`. A value written for 0.1 that holds `*`, `_`, `[` or a `<…>` tag reads as Markdown under 0.2.

## v0.43.0 - 2026-11-08

- **The quiver builds and checks against `@quillmark/wasm` 0.135.** Every quill, example and template renders unchanged under it with no warning. The README's Node example parses with `Document.parse`, the 0.135 name for `Document.fromMarkdown`.
- **A USACE report appendix quill is added.** `usace_report_appendix@0.0.1`
  typesets the Portland District ENC standardized report appendix: a purple
  Standard Form 901 (11-18) CUI cover sheet, CONTENTS, TABLES, FIGURES and
  EQUATIONS on roman pages, then APPENDIX A - TITLE from the letter and title
  fields. `appendix.appendix_type` picks the Word template: a Standardized
  Report Appendix uses the letter and title typed in, and each Feasibility
  Study appendix (A Engineering to G Public Involvement) sets its own letter
  and title, with FS Appendix B printing no executive summary. CONTENTS lists those front headings, indented with roman page
  numbers, ahead of the appendix sections. `appendix.executive_summary`,
  when filled, prints on page i before CONTENTS under a centered EXECUTIVE
  SUMMARY, its headings numbered in bold capitals (1. INTRODUCTION) and
  its subheadings numbered 1.1, as in the Feasibility Study appendix
  templates. Left blank, the page is omitted. Heading 1s are its sections,
  numbered A.1 in bold capitals, pages
  number A-1, A-2, and tables and equations number Table A-1 and Equation A-1,
  captioned above. The running header carries the project name under the CUI
  banner. The face is Liberation Sans, an Arial metric-compatible. Under the
  CUI designation block the cover prints the full DoDI 5230.24 distribution
  statement (B to F) from the statement, up to three reasons, the date of
  determination, and the referral office, and the export-control warning when
  a reason is Export Controlled. A statement and reasons that DoDI 5230.24
  Table 1 does not allow print a red CHECK DISTRIBUTION STATEMENT note.
  Export Controlled outside statements B–E prints that note once. Statement
  F with no referral office and no controlling office prints a note telling
  the writer to fill in the office, and does not print the statement
  sentence. `cui.marking` is `off`, `banners`, or `banners_and_cover`. Off,
  the default, prints no banners and no cover. Banners puts the designation
  block, statement and warning at the bottom right of the first page. It is
  a `0.0.x` draft, packed only with `--drafts`. The USACE Report Appendix
  template pins `@0.0`, as do seven USACE Feasibility Study Appendix
  templates, A Engineering to G Public Involvement. Each carries its Word
  template's executive summary guidance and page count (Cost Engineering's
  template has none) and the template's skeleton sections.

- **CUI markings are one choice and default to off.** `cui.marking` replaces
  `cui_enabled` and `printing.cui_cover`. `off` prints no banners and no
  Standard Form 901 cover, which is what a new document does. `banners`
  prints the banners only. `banners_and_cover` prints the banners and the
  cover, and the cover cannot print without the banners. `cui.distribution`
  defaults to blank. When markings are on and it is blank, the page prints
  a note telling the writer to choose a distribution and does not print one
  for them. Fields in the CUI group drop the `cui_` prefix, so a `cui:`
  block copies onto the technical memorandum and the major report as-is.

- **A USACE Portland District ENC report quill is added.**
  `usace_major_report@0.0.1` typesets the major maintenance report (MMR),
  major rehabilitation report (MRR), engineering documentation report (EDR),
  design documentation report (DDR), feasibility study and Phase 1A report: a
  purple Standard Form 901 (11-18) CUI cover sheet, a title page with the
  report number, the stacked location block, the project name, the design
  stage and the month and year, then roman front matter: the executive
  summary, whose headings print as 1. INTRODUCTION and 4.1 Plan Components,
  CONTENTS, TABLES, FIGURES and EQUATIONS, APPENDICES, PERTINENT DATA,
  PREVIOUS AND PLANNED REPORTS, and ACRONYMS AND ABBREVIATIONS. Each Heading 1
  starts a page as SECTION 1 - TITLE, its pages number 1-1, 1-2, and its
  tables and equations number Table 1-1 and Equation 1-1, captioned above.
  Heading 2 prints as 1.1 in bold capitals; Heading 5 is bold underlined and
  Heading 6 is underlined; numbered lists are 1) a) i). The report type prints
  on the title page (MAJOR MAINTENANCE REPORT NO.) and, abbreviated, after the
  design stage (30 Percent MMR, 30 Percent Feasibility Study) and in the
  running header, which carries the project name and the stage in capitals
  (PROJECT NAME 30% FEASIBILITY STUDY) under the CUI banner. A Phase 1A report
  prints no number and no design stage: its title page prints Phase 1A Report
  under the project name and Prepared By: US Army Corps of Engineers, Portland
  District above the date, and its running header ends PHASE 1A. The face is
  Liberation Sans, an Arial metric-compatible. Under the CUI designation block
  the cover prints the full DoDI 5230.24 distribution statement (B to F) from
  the statement, up to three reasons, the date of determination, and the
  referral office, and the export-control warning when a reason is Export
  Controlled. A statement and reasons that DoDI 5230.24 Table 1 does not allow
  print a red CHECK DISTRIBUTION STATEMENT note. Export Controlled outside
  statements B–E prints that note once. Statement F with no referral office
  and no controlling office prints a note telling the writer to fill in the
  office, and does not print the statement sentence. `cui.marking` is `off`,
  `banners`, or `banners_and_cover`. Off, the default, prints no banners and
  no cover. Banners puts the designation block, statement and warning at the
  bottom right of the title page. It is a `0.0.x` draft, packed only with
  `--drafts`. The USACE Major Maintenance Report, Major Rehabilitation Report,
  Engineering Documentation Report, Design Documentation Report, Feasibility
  Study and Phase 1A Report templates pin `@0.0`, each with its Word
  template's executive summary headings, sections and appendices.

- **CUI markings are one choice and default to off.** `cui.marking` replaces
  `cui_enabled` and `printing.cui_cover`. `off` prints no banners and no
  Standard Form 901 cover, which is what a new document does. `banners`
  prints the banners only. `banners_and_cover` prints the banners and the
  cover, and the cover cannot print without the banners. `cui.distribution`
  defaults to blank. When markings are on and it is blank, the page prints
  a note telling the writer to choose a distribution and does not print one
  for them. Fields in the CUI group drop the `cui_` prefix, so a `cui:`
  block copies onto the technical memorandum and the report appendix as-is.
  `cover.typ` matches the technical memorandum, including the Statement F
  fix and the single Export Controlled error.

- **A USACE technical memorandum quill is added.** `usace_tech_memo@0.0.1`
  typesets a Portland District ENC technical memorandum: a purple Standard
  Form 901 (11-18) CUI cover sheet, a title page with the stacked location
  block, roman front matter (CONTENTS through ACRONYMS), and a body whose
  Heading 1s are Purpose, Summary, Discussion, Recommendation and
  References. Captions sit above tables, figures and equations and number
  straight through (Table 1, Figure 1, Equation 1). Typesetting follows the
  Portland District ENC Word template: the title page puts the memorandum
  number and location at the right and the study, subject, prepared-for/by
  and date in the center; CONTENTS, TABLES, FIGURES and EQUATIONS share
  roman pages; APPENDICES through ACRONYMS each start a page; Heading 1s
  are the template's Heading 2 (12 pt bold capitals, 1.1 numbering, no
  page break); Heading 5 is bold underlined and Heading 6 is underlined;
  numbered lists are 1) a) i). Front matter uses roman page numbers; the
  body uses 1-1. CUI banners print at the top and bottom of front-matter
  and body pages when markings are on. Under the CUI designation block the
  cover prints the full DoDI 5230.24 distribution statement (B to F) from
  the statement, up to three reasons (full category headings), date of
  determination, and referral office, and the export-control warning when
  a reason is Export Controlled. Fields are grouped as the memorandum,
  CUI, and front matter, and the example lives on the fields. `cui.marking`
  is `off`, `banners`, or `banners_and_cover`. Off, the default, prints no
  banners and no cover. Banners prints the banners and puts the designation
  block, statement and warning at the bottom right of the title page.
  Banners and cover prints the banners and the SF 901 cover. Prepared by
  and the acronym list default to blank, so a
  new document omits that title-page line and the ACRONYMS page. Invalid
  letter/reason combinations and Statement A with CUI print a red check
  note. Export Controlled outside statements B–E prints one note.
  Statement F with no referral office and no controlling office prints a
  note telling the writer to fill in the office, and does not print the
  statement sentence. The face is Liberation Sans, an Arial
  metric-compatible, because Arial itself cannot ship in the quiver. It
  is a `0.0.x` draft, packed only with `--drafts`. The USACE Technical
  Memorandum template pins `@0.0`.

- **CUI markings are one choice and default to off.** `cui.marking` replaces
  `cui_enabled` and `printing.cui_cover`. `off` prints no banners and no
  Standard Form 901 cover, which is what a new document does. `banners`
  prints the banners only. `banners_and_cover` prints the banners and the
  cover, and the cover cannot print without the banners. `cui.distribution`
  defaults to blank. When markings are on and it is blank, the page prints
  a note telling the writer to choose a distribution and does not print one
  for them. Fields in the CUI group drop the `cui_` prefix, so a `cui:`
  block copies onto the report appendix and the major report as-is.

- **The templates are published under Airmark.** `templates/templates.json`
  is an object, `{ "publisher": "Airmark", "templates": [...] }`, where it was
  the bare array of entries: `publisher` names the author a template library
  shows on each template, and `templates` holds the entries unchanged. A
  consumer that reads the manifest reads its entries from `templates`.

## v0.42.1 - 2026-10-30

- **A font family that covers a whole body paragraph renders in
  `usaf_memo@0.3.0` and `army_memo@0.1.0`.** The body's paragraph numbering
  dropped a family run spanning an entire paragraph, list item, continuation
  or heading, and the paragraph drew in the body font. In `usaf_memo`, a
  code span or a strikethrough across a whole paragraph is kept too.

- **A single reference wraps with the subject in `usaf_memo@0.3.0`.** The
  subject and its parenthesized reference fill the line and wrap at the word
  that no longer fits. A reference too long for the rest of the line no longer
  drops whole to the next one, and a wrapped subject no longer pushes the
  reference onto a line of its own.

- **Bold renders in the `usaf_memo@0.3.0` tag line.** The quill bundles
  Spectral SC Bold, so a bold run in the tag line no longer draws in the
  regular weight.

- **`medal_citation@0.1.0` draws its medals clean and sharp.** Each medal
  image is three times its former resolution, about 280 ppi at print size,
  with the compression noise gone, and sits on plain white: the speckled
  halos around the Commendation and Meritorious Service medals and the gray
  blotches behind the Achievement Medal no longer print. The Achievement
  Medal's ribbon is silver gray with ultramarine blue stripes, as the medal's
  description gives it, in place of a khaki gray with steel blue stripes.

## v0.42.0 - 2026-10-29

- **Take quillkit 0.21.0, `@quillmark/quiver` 0.39.0 and `@quillmark/wasm`
  0.133.0, which every consumer now needs.** Each
  quill's example moves from its root `example.md` into `Quill.yaml`: each
  field declares the `example:` the file gave it, and each kind with a body a
  `body.example`. A build before 0.133 refuses `example:` on a field, so it
  can no longer load these quills. The example holds one card per kind, so the
  AF Form 4141 example shows its first experience row and the DAF Form 4392
  example its first itinerary leg, and the `afmc_moa` example gains a
  background paragraph. The `example.md` files are gone from the package.

## v0.41.0 - 2026-10-26

- **Take quillkit 0.20.0 and `@quillmark/wasm` 0.130.0.** The studio deploy
  no longer offers the templates: quillkit 0.20 drops studio's template picker,
  so the Pages and Vercel deploys open quills only. `npm test` still renders
  every template, and the package still ships `templates/`. `npm run site` is
  `npm run build`, writing `dist/`, and `npm run dev` is `quillkit serve`.

- **Template tags follow one taxonomy.** Each template is tagged on service,
  document type and purpose. Templates built on DAF guidance carry both
  `air-force` and `space-force`, memo-based templates carry `memo`, forms carry
  `form`, and the point, talking and background papers carry `briefing`.
  `memorandum` becomes `memo`, and DAF Form 1206 trades `promotion` for
  `nomination`.

- **An Air Force paper quill is added.** `usaf_paper@0.1.0` typesets the
  point, talking, bullet background, background and position papers
  (AFH 33-337, 27 May 2015, chapter 16). The title field prints the paper's
  name. A heading prints in capitals, flush left. A bulleted list prints
  dashes, and a numbered list prints `1.`/`a.`/`(1)`/`(a)` with each paragraph
  wrapping to the left margin. The identification line at the foot of the
  first page prints the point of contact, office symbol, phone, typist's
  initials and date, and a blank subject leaves off ON as well. Each paper
  has its own template, which walks through that paper's flow, and the
  template picker says when to use each. The formal trip report is a
  `usaf_memo` template (p. 186).

## v0.40.0 - 2026-10-23

- **An Army memorandum quill is added.** `army_memo@0.1.0` typesets a U.S.
  Army memorandum to AR 25-50: the DA letterhead and seal in black ink, the
  office symbol with its ARIMS record number and any other information, such
  as a contract number, the date or a fillable `Date` field on the second line
  below the seal, a bold suspense date above it, and MEMORANDUM FOR one to
  five addresses, SEE DISTRIBUTION or RECORD. MEMORANDUM THRU gives each
  routing office a signature and a comment field beside its address. The body
  numbers `1.`, `a.`, `(1)`, `(a)`, a quarter inch in per level to `(1)`,
  with `(a)` under `(1)`, two spaces after each designator and sentence, and
  at least two of a sentence's words on each side of a page break, and prints
  the references as its first paragraph and a code block as unnumbered lines.
  The closing carries the authority line, the signature block at the center of
  the page beside the enclosure listing in AR 25-50's forms, and the DISTRIBUTION and CF lists in capitals, as the
  addresses are; a distribution list that starts the next page is marked
  `(see next page)` on this one. The closing never starts a page without the
  last two lines of the text, or the last two rows of a table the text ends
  in. Continuation pages repeat the office symbol and subject and are numbered
  at the foot. Classification banners and the CUI block are `usaf_memo`'s, in
  black, set from a `classification` section holding the `level` and the
  banner's `dissemination` control, which a blank or UNCLASSIFIED banner
  drops. It is released at `0.1.0`, past the `0.0.x` draft tier, so a
  deployment without `--drafts` serves it. The Army Memo template pins
  `@0.1` and carries a record number placeholder, since AR 25-50 2-4a(2)
  requires one on every memorandum.

- **`cyber_career_plan@0.1.0` moves the Maj board to YG+9.** A 2018 year
  group meets its board in 2027. The board shares its column with Cyber 300,
  printed above it, and no longer with IDE 1st look.

- **A reference that wraps sets its second line under its own letter** in
  `usaf_memo@0.3.0` and `usaf_letter@0.1.0`.

- **The Cyber Career Plan template is removed.** `cyber_career_plan@0.1.0`
  stays in the quiver; only its starter leaves `templates.json`.

## v0.39.0 - 2026-10-19

- **Take quillkit 0.18.1 and `@quillmark/quiver` 0.38.1.** Studio carries
  `@quillmark/wasm` 0.126.2, so it loads `medal_citation@0.1.0`, whose
  `max:` on a `richtext` field the 0.126.1 that quillkit 0.18.0 carried
  refused.

- **`medal_citation`'s three certificates follow an issued Air and Space
  Achievement Medal.** Each sets in TeX Gyre Termes, as the quiver's other
  Times quills do, where it set in Liberation Serif, and keeps its own image
  and wording. The headings print in regular weight; the recipient, the
  reason and its period print in bold. The accomplishments paragraph sets at 10pt, justified 1in from each
  edge, and steps down to 8pt to fit its space, so a 1350-character paragraph
  fits on every medal, with or without an oak leaf cluster. A later award's
  cluster prints under the medal name. Every medal closes on GIVEN UNDER MY
  HAND with the date in bold beneath it, as 13 OCTOBER 2026, where the
  Achievement Medal printed "THIS 13th DAY OF OCTOBER 2026". The approving
  official signs in a signature field above a 2.5in rule. The name prints in
  bold under the rule, with the grade and duty title beneath, and the seal
  stands to the right. Every medal takes the same fields, named for what
  they hold: `medal` is a plain choice listed in order of precedence;
  `recipient` takes the grade and name, where `rank` did; `reason` takes what
  follows FOR, where `service` did; and `signed_on`, `signer_name`,
  `signer_grade` and `signer_title` are shared, where the Achievement Medal
  took `afam_signed_on` and a "NAME, Rank, USAF" `commander_name`, the
  Meritorious Service Medal took `msm_commander_name`, and the others took
  `commander_name`, `commander_grade` and `commander_title`. The date and
  approving official default to blank, where NAME, Rank, USAF and 13 October
  2026 printed when left alone. A document saved with the old fields warns
  that they are unknown and prints no recipient, reason, date or approving
  official until they are re-entered. `oak_leaf_cluster` is a count: 0 prints
  none and 3 prints THIRD OAK LEAF CLUSTER, where it was a choice from Basic
  to Tenth Oak Leaf Cluster. Four new fields, `special_order`, `condition`,
  `pas` and `rdp`, print the certificate's foot line, as "Special Order:
  G-12214", "Condition: 4", "PAS: DM1LFHS2" and "RDP: 19 AUG 2025"; a blank
  field prints no entry.

## v0.38.0 - 2026-10-19

- **Take `@quillmark/wasm` 0.126.2, and cap `medal_citation`'s
  accomplishments at 1350 characters.** The field declares `max: 1350`, so an
  editor on `@quillmark/svelte` with the cap takes no keystroke past it and a
  longer stored paragraph warns `validation::over_length` and renders whole,
  where the plate cut it at 1350.
  A host loading the quiver on `@quillmark/wasm` before 0.126.2 fails to load
  `medal_citation@0.1.0`, which 0.126.1 refuses `max:` on.

## v0.37.0 - 2026-10-17

- **Take `@quillmark/wasm` 0.126.1.** Every quill, example, template and
  design fixture renders the same pages as before, and every field keeps its
  address. A stored value of a former `string` field holding a line break,
  other than `daf4392`'s `notes`, renders the break as a space and warns
  `validation::line_break_folded`; `quillmark check --strict` lists each one.
  Every `Quill.yaml` spells its text
  fields as `text` or `richtext` with `multiline:`, where it spelled
  `string`, `plaintext` and `inline:`. The eight quills that grouped their
  fields under `sections:`, which 0.126 refuses, group them with `ui.group`
  in one flat `fields:` map, so the editor draws the same sections, and load
  with `quill::deprecated_groups`. A plate that computes with a former
  `string` value (`af4141`, `daf1206`, `daf4392`, `classic_resume`,
  `cyber_career_plan`, `usaf_memo@0.2.0`) reads it through `qm.str`, so the
  form cells, the PDF author and the memo package see the strings they saw.
  The studio and the site build on quillkit 0.18.0, which carries 0.126.1,
  and the quiver on `@quillmark/quiver` 0.38.0.

- **A medal citation quill is added.** `medal_citation@0.1.0` typesets the
  Air and Space Achievement Medal, the Meritorious Service Medal, and the Air
  and Space Commendation Medal. Medal picks which. The accomplishments
  paragraph is 1350 characters, including spaces. Basic prints no oak leaf
  cluster; a later award prints the cluster, in capitals, under the medal
  name. Each citation opens on its own starter. The citation text is 15pt.
  On each medal the accomplishments wrap in the certificate's text block,
  36pt inset and 540pt wide, 26pt below the heading, and the paragraph stays
  on the page. The signature and the seal sit at the bottom of the page. The accomplishments field is one
  wrapping paragraph. `medal_citation.md`,
  listed as `medal-citation`, is the starter.

## v0.36.0 - 2026-10-12

- **v0.35.8 re-cut as a minor release.** Its contents are unchanged: the move
  to `@quillmark/wasm` 0.125.0 and the click coverage in
  `cyber_career_plan@0.1.0` change every plate and `Quill.yaml`, which a patch
  number undersold. Every quill, example, template and saved document renders
  as under v0.35.8.

## v0.35.8 - 2026-10-12

- **A click on a label or milestone in `cyber_career_plan@0.1.0` opens its
  field.** A fact's caption opens that fact, and a record row's label (Constraints,
  Stratifications, Awards, each qualification group, Certifications,
  Deployments, Notes) opens the field the row prints. A course milestone or
  the IDE or SDE window opens the qualification tick that marks it done, and a
  board, the Eligibility label or the count of milestones past the window opens
  the year group. Every click that reached a field still reaches it, and the
  page renders as before.

- **Take `@quillmark/wasm` 0.125.0, `@quillmark/quiver` 0.37.0 and `quillkit`
  0.17.0.** Every quill, example and template renders as before, pixel for
  pixel, and a click in the preview reaches the same fields: a document saved
  against any quill here opens and renders unchanged. Every plate imports the
  helper as `qm` at 0.2.0, and `cyber_career_plan@0.1.0` prints `move_cycle`
  through `qm.ink` and claims its stratifications table, which 0.125 no longer
  regions on its own. Every `Quill.yaml` puts its grouped fields under
  `sections:`, where it spelled `ui.group`; each quill's schema and blueprint
  are equal to 0.124's, so the editor draws the same panels in the same order.

- **Every field `cyber_career_plan@0.1.0` prints is click-to-edit in the
  preview.** A click on the name, the dates, the year group, a timeline year,
  a tour's title or length, a constraint's year, a stratification's year or
  a qualification's box opens that field in the editor, where most
  reached nothing. A click on a tour or constraint bar opens its row, and one on the
  current assignment opens `move_year`. The page renders as before.

- **Ship a Cyber Career Plan template.** `templates/cyber_career_plan.md` is a
  filled-in `cyber_career_plan@0.1` chart whose three vectors are named
  Vector 1, Vector 2 and Vector 3, listed in `templates.json` as
  `cyber-career-plan`. Every quill renders as before.

- **The studio client pins `prosemirror-view` 1.42.6**, through `quillkit`
  0.16.1 and on into 0.17.0, which closes the paste-handling XSS of
  GHSA-c8x8-7fp4-3x9w. The package's assets are unchanged.

## v0.35.7 - 2026-10-10

- **Take `@quillmark/wasm` 0.124.0, `@quillmark/quiver` 0.36.0 and `quillkit`
  0.16.0.** Every quill, example and template renders as before. Under 0.122
  only `true` and `false` are YAML booleans, so an unquoted `yes`, `no`, `on`,
  `off`, `y` or `n` reads as text, and fails validation under a `boolean`
  field; no quill, example or template writes one. Under 0.124 a
  `<qm-table>` wrapper's `widths` and `headless`, a `<qm-cell>`'s alignment,
  task-list boxes and typed spaces render in every Typst quill.

- **A headless table's first row is set in body weight** in `usaf_memo` and
  `usaf_letter`: only a table with a header row bolds its first row.

- **`usaf_memo` places a table where its `<qm-table align>` says**, centered
  or right, where the memo set every table flush left.

- **A table inside a subparagraph of `usaf_memo@0.3.0` hangs under that
  subparagraph's text** (#186), where it printed at the left margin. It takes
  the offset a block quote there takes, in USAF and DAF style alike, and a
  top-level table stays flush left. The table, its `<qm-table>` placement and
  its `widths` measure against the width left beside the offset, so a weighted
  or wide table stays inside the text column. A memo with a table under a
  subparagraph reflows; one without renders as before.

- **What hangs under a paragraph in `usaf_memo@0.3.0` lines up with its
  text**, per AFH 33-337: its subparagraphs, continuation paragraphs, block
  quotes and tables. Each was measured against the label of the paragraph
  after it, so under `9.` they sat a digit's width right of the text, under
  `h.` 2.7pt left and under `l.` 6.2pt right. A memo moves where a label and
  the next one differ in width.

- **A paragraph after a table, list, block quote or code block in
  `usaf_letter@0.1.0` sits a blank line below it**, where it ran into the
  block's last line.

- **A signature-block line that runs long wraps under its third character**
  in `usaf_memo@0.3.0` and `usaf_letter@0.1.0`, per AFH 33-337: the overflow
  indents by the width of the line's first two characters. Only a long name
  line shifts the block left; a long duty title wraps in place at 4.5 in.

- **The Classic Resume template and `classic_resume@0.1.0`'s example are
  rewritten** around a new sample person, Philip J. Fry, and open with a
  Summary card; the schema is unchanged.

- **A CUI document's tag line stands above the CUI designation indicator
  block on page 1** in `usaf_memo@0.3.0`, `usaf_memo@0.2.0` and
  `usaf_letter@0.1.0`, where the two printed through each other. Page 1's
  body ends above the pair, so it can break a few lines sooner; the tag line
  keeps its place on every later page, and a document without both renders as
  before.

## v0.35.6 - 2026-10-01

- Remove pass request template


## Unreleased

- **The Pass Request template is removed.** `pass_request.md` and its
  `pass-request` entry in `templates.json` are gone.

## v0.35.5 - 2026-10-01

- Date the remaining signing and briefing dates to today
- Date usaf_memo templates and example to today


## Unreleased

- **Signing and briefing dates in the templates and examples read `today`.**
  The USAF Memo, USSF Memo, Appointment Letter, Pass Request, Rebuttal and
  USAF Personal Letter templates set their `date` to `today`, and the DAF Form
  4392 template its `briefed_date`, so each prints the day it is opened. A
  memo or letter whose date is cleared gets a fillable date field. The `usaf_memo@0.3.0`,
  `usaf_memo@0.2.0` and `usaf_letter@0.1.0` examples date their memo, letter
  and indorsements `today`. The Pass Request indorsement stays blank for the
  commander to date. Dates of past events and planned travel keep fixed values,
  and no schema default changes.

## v0.35.4 - 2026-10-01

- Add a USAF Personal Letter template


## Unreleased

- **A USAF Personal Letter template is added.** `usaf_letter.md`, listed in
  `templates.json` as `usaf-letter`, is a placeholder personal letter on
  `usaf_letter@0.1` whose body says how to write one. Its date is left blank,
  so the PDF carries a fillable date field for the signer.

## v0.35.3 - 2026-10-01

- docs(classic_resume): Futurama-themed experience, New New York location


## v0.35.2 - 2026-10-01

- classic_resume: set Certifications and Skills at the margin
- classic_resume: drop the summary from the example and template
- Add a Classic Resume template and refresh classic_resume's example
- Rewrite quill field descriptions to be short and plain


## Unreleased

- **A Classic Resume template is added.** `classic_resume.md`, listed in
  `templates.json` as `classic-resume`, is a filled-in one-page resume on
  `classic_resume@0.1`.

- **`classic_resume@0.1.0`'s example is rewritten** around a new sample
  person, Nibs Bin; its schema is unchanged.

- **Field descriptions are rewritten to be short and plain.** Every hint in
  `usaf_memo@0.3.0`, `usaf_letter`, `af4141`, `daf1206`, `daf4392`,
  `afmc_moa`, `classic_resume` and `cyber_career_plan` now says what the field
  is for and the one thing most people need to know, in the same words for the
  form editor and the Markdown blueprint. Markup instructions, layout minutiae
  and regulation edge cases are gone. `afmc_moa` gains a `main` description
  saying its sections print in DoDI 4000.19 order whatever order the cards are
  added in. Schemas and rendering are unchanged; `usaf_memo@0.2.0` keeps its
  descriptions.

- **`classic_resume@0.1.0` sets Certifications and Skills at the margin.**
  Their items were set in to where an entry's bullet text starts, with no
  bullet beside them to say why, so the page stepped in after Summary and back
  out at the next entry, and a skills label stood apart from the entry headings
  it reads like. They now start at the margin with the section's prose and
  headings. `item-grid` in the package's `components.typ` drops its left
  padding, a patch outside upstream. The schema and every other section are
  unchanged.


## v0.35.1 - 2026-10-01

- Remove the DEROS extension request template


## v0.35.0 - 2026-10-01

`cyber_ribbon_chart` is renamed `cyber_career_plan`, and it and
`classic_resume` leave the `0.0.x` draft tier at `0.1.0`, so a deployment without `--drafts` now serves them, and their schemas
are now kept stable. `classic_resume@0.1.0` needs `@quillmark/wasm` 0.118 or
later; `cyber_career_plan@0.1.0` needs 0.121. Every other quill is unchanged.

- **`classic_resume` and `cyber_career_plan` are released at 0.1.0.** Both
  move from `0.0.1`, which is not kept: a document pinned to `@0.0.1` needs its
  `$quill:` line rewritten to `@0.1.0`, or to the bare name; its data is
  unchanged.

- **The DEROS extension request template is removed.** `deros_extension.md`
  and its `deros-extension` entry in `templates.json` are gone.

- **`cyber_ribbon_chart` is renamed `cyber_career_plan`.** The quill is a
  prototype, so it is renamed in place and no `cyber_ribbon_chart` is left
  to resolve: a document needs its `$quill:` line rewritten to
  `cyber_career_plan`, and is otherwise unchanged. The exported PDF is titled
  `Career Plan — <name>`, and the description reads "17X Cyber Operations
  Officer career plan: current assignment, vectors and record". The design
  fixtures and checks move to `design/cyber_career_plan/`.

- **`cyber_career_plan`'s `qualifications` draws flat in its
  section.** It declares `ui.layout: flat`, so `@quillmark/svelte` 0.17 draws
  the four checklists under the Qualifications section's header, with the
  field's description as the header's hint, where it drew the header, then a
  "Qualifications" label over a framed subform, then the checklists. The data,
  the page and the blueprint are unchanged. The quillkit 0.13.0 studio predates
  svelte 0.17 and still draws the frame.

- **`classic_resume@0.1.0` fixes ahead of the freeze.**
  - A row taller than a page breaks across pages; it ran off the foot of one
    and lost its text. A row that fits on a page is still kept to one.
  - The continuation pages' running head reads the name heading alone, so a
    `#` heading written in a card body never stands in for it.
  - A row left wholly blank, a blank certification item and a blank skills
    label print nothing, where each left a gap.
  - A contact or project link is trimmed before it is read, a value already
    written as a `mailto:` or `tel:` link keeps its target, and an uppercase
    `HTTPS://` links.
  - The name, the bullet and the contact separator scale with `font_size`. At
    the default 12pt nothing moves; at 11pt or 11.5pt they set a little
    smaller, in proportion.
  - Descriptions say what the page does: a card may carry prose under its
    heading, an email address or phone number in a project link links, and a
    blank summary title sits under the name only when the summary leads.

- **`cyber_career_plan@0.1.0` fixes ahead of the freeze.**
  - Typed notes take only the lines they need, and the notes and the
    "Discussed with" line move together, so a long body never leaves the
    signature line alone on page 2. The `maximal.md` page has room for seven
    typed lines.
  - A window starting before the year group reads `YG−4`, not `YG+−4`. With a
    start year and no year group, the axis shows years alone and draws no
    milestone, where it drew every course as overdue.
  - A long vector `track` steps down in size and is clipped to its row; it
    printed over the Eligibility rail.
  - A stratification row with no year prints a dash for it, not `0`, and the
    rows set at the record's size.
  - `timeline_years` draws at most eighteen years. A tour's length is rounded
    to the half-year before it is checked, so 4.2 draws as 4 years without the
    dagger.
  - A degree ending "(in progress)" prints the degree with "in progress" as a
    note under it, where the words wrapped.
  - A constraint label is cut at the page edge instead of running off it, the
    current-assignment block stays open when the move falls past the window,
    and a nameless chart's PDF is titled "Career Plan".
  - The qualification matrix titles are in sentence case, as the page prints
    them.

## v0.34.0 - 2026-09-30

Every quill now needs `@quillmark/wasm` 0.117 or later to load;
`usaf_memo@0.3.0`, `afmc_moa`, `classic_resume` and `daf1206` need 0.118, and
`cyber_ribbon_chart@0.0.1` needs 0.121 to render. `cyber_ribbon_chart` and
`classic_resume` were reshaped in place as prototypes. `usaf_memo` and
`usaf_letter` set the tag line in Spectral SC.

- **`cyber_ribbon_chart@0.0.1` is reorganized around the assignment held
  now.** The quill is a prototype, so 0.0.1 changes in place and every
  existing chart document needs rewriting.
  - `duty_title` and `unit` are two fields, and `afsc` is new; the three
    read as one line under the name. `move_year` and `move_cycle` are new:
    the page draws the current job once across every vector row, up to the
    move, and each vector starts from there.
  - The editor groups are four, one task each: Officer (opens first, and
    holds every required field, `timeline_start_year` included), Plan (the
    timeline's width, the move, constraints and vectors), Record, and
    Qualifications.
  - A tour takes `years` (a number) in place of the `duration` enum, and
    loses `vml`. Tours lay end to end from the move, so each one's cycle
    follows from the lengths before it and prints on the block; the "held to
    the next cycle" dagger goes.
  - A vector's `label` and `focus` become one `track`. Its rank (Primary,
    Alternate, Backup) comes from its position.
  - New `constraints`, up to three `{note, through}` rows, each drawn under
    the axis as a bar from the left edge of the timeline to the end of its
    year.
  - `adjusted_yg` is `integer?`: blank rather than `0` when unchanged.
  - A stratification row is `{year, rater, hlr}`, and `year` is an integer.
    The page sorts the rows most recent first.
  - The education matrix ticks `sos` (with DG or top third as its detail),
    and IDE and SDE each split into a candidate and a graduate tick. A ticked
    course or school strikes its milestones on the timeline, so an SOS
    graduate no longer sees "SOS window" ahead of them.
  - `adjusted_yg: 0` reads as blank. Stratifications take `max: 3`.
  - The page is redrawn on one rail: every row under the name hangs its label
    in a left column, the timeline's rows, the record's and the notes', and
    those labels are its only headings. Five type sizes (6, 7, 8, 9 and 18pt)
    serve the page, bar the marks that set to a narrow column, and no text is
    lighter than 40% gray, so it survives a photocopy.
    - The name stands on the facts' labels, and the AFSC, duty title and unit
      under it share a baseline with their values, breaking before the unit
      rather than inside it. One **Year group** fact prints the year the
      boards count from, noting `adjusted from` the commissioning year.
    - A constraint running past the window is left open at its end, and a
      label longer than its bar runs on past it on one line.
    - Eligibility is two lanes. Boards and courses stand on their years, and
      IDE and SDE are each one span of four looks, split by year; looks
      already past open the span at the left edge. A course passed unticked
      stands in the rail before the window, saying when it was due. Year
      rules run from the lanes down behind the tours.
    - The current job is drawn once across every vector row, duty title over
      "Current · to Summer 2028". A move before the window lays the tours
      from their real start and cuts them at the left edge, and a tour the
      window cuts runs into its edge open. Every duty tour takes one shade,
      since its row's label says which vector it is, and a school is
      outlined.
    - Tour blocks and the current block fit their text by one rule: the small
      print goes a phrase at a time, then the title steps down the type
      scale, each setting tried flat and then turned up the side. A title
      breaks between words only, so `JFHQ-C` never strands its `C`, and a
      block too small for any setting is left blank rather than overprinted.
      A tour length outside 0.5 to 4 draws at the nearer end under a dagger.
    - The legend keys only the marks that do not name themselves (the
      current job, a school and the dagger) beside a count of the milestones
      past the window.
    - The record is a row to a part, and a part with nothing in it goes:
      stratifications as a Rater and HLR table, its HLR column dropping when
      no row has one; awards; one row per qualification matrix, what is held
      leading it with its detail; certifications; deployments.
    - The notes are ruled at a quarter inch to the foot of the page with the
      typed notes set on the ruling: `maximal.md` holds four typed paragraphs
      at twelve and eighteen years, where one fit before.
    - A blank start year opens the window on the year group. A new chart,
      with neither, prints a dash for the year group and an axis of YG+0 to
      YG+11 in place of the years 0 to 11.

- **`classic_resume@0.0.1` prints each section's heading from its `title`
  default, makes the name, the contacts and the project links click-to-edit,
  and spaces the page evenly.** The quill is a prototype, so 0.0.1 changes in
  place.

  A section's usual heading is its `title`'s `default:` — `Work Experience`,
  `Education`, `Skills` — so a new card's form and the blueprint show the
  heading the page prints, where the field stood blank over a table in the
  plate. An authored `title: ""` prints no heading, which sets a summary
  straight under the name. `extra` and the `heading` group go: a qualifier is
  part of the title, as in `Selected Projects`. `link_contacts` goes, and a
  contact that reads as an email address, a web address or a phone number
  always links. A project's `url` is `link`, linked by the rule a contact is,
  so `github.com/you/project` links as its `https://` form did and prints as
  written. A skills row's `text` is `items`, the label the editor already
  showed. `other.entries` declares no `default: []`, so the blueprint shows its
  row as it shows every other kind's. Skills moves ahead of Projects, the order
  a new resume opens in and Add Card lists. A document still using `extra`,
  `link_contacts`, `url` or `text` loads and renders, warning
  `validation::unknown_field` at each, and prints without it.

  The name, each contact and each project link printed a value the plate
  computed with, which carries no click target. Each now prints its ink twin,
  so a click on any of them in the preview goes to its field, as a click on a
  section heading does now that the heading is a field's default.

  The contact line breaks only between two contacts, where it broke inside one
  (`github.com/` over `you`), and never ends or opens on a diamond. The diamond
  is centred on the x-height, where it hung below it, with a real space on
  each side, so text copied or parsed out of the PDF reads `a@b.com ◆ (555)
  123-4567` rather than `◆(555)`. What follows a section's rule stands 3.5pt
  beyond the leading off it, whether it is prose, a list or an entry, where
  prose sat at the leading and an entry 5pt beyond it; the name and contacts
  stand 10pt beyond the leading off the first section, and section titles are
  tracked 0.04em. An entry keeps 1em between its left text and its dates. A
  project's link is set at 0.85em, where it was a fixed 8pt. A blank name
  prints no heading and leaves no empty PDF bookmark. Every page after the
  first carries the name and `2 of 2` in a small italic running head. A card
  of an undeclared kind is left off the page under the engine's
  `validation::unknown_card` warning, where it failed the render. The example
  keeps to one page.

- **Take `@quillmark/wasm` 0.118.0, `@quillmark/quiver` 0.32.0 and `quillkit`
  0.12.0. Every quill now needs wasm 0.117 or later to load, and
  `usaf_memo@0.3.0`, `afmc_moa`, `classic_resume` and `daf1206` need 0.118,
  which reads a card kind's `seed:`.** 0.117 refuses `example:` on a field at
  any depth and `body.example`, and every quill declared them, so none loaded
  under it. Each is deleted from every quill, in every version, published ones
  included; a 0.116 engine still loads a quill declaring no `seed:`. The format
  hint an example alone carried moves into its field's `description`, as in
  `'FIRST M. LAST, Capt, USAF'`, and a body example's rules move into the
  `description` of `main` or of its card kind, which the blueprint prints on the
  `$kind` line in place of the quill's own description. Every document renders
  as before.

- **Take `@quillmark/wasm` 0.121.0, `@quillmark/quiver` 0.33.0 and `quillkit`
  0.13.0. `cyber_ribbon_chart@0.0.1` now needs wasm 0.121 or later to render;
  under an older engine it loads and fails to compile. Every other quill renders
  as before.** A matrix member is ticked by being
  present, so a qualification is written `sos: true` or `sos: {detail: DG}` and
  an unticked one is left out. A document storing `held` fails validation as
  `validation::held_stored` and does not render: drop the key, and delete any
  member written `held: false`. A mapping naming no `held`, `{}` included, reads
  ticked where it read unticked. The plate reads the four matrices through the
  helper's `roster`, so the page is unchanged.

- **Add Card writes starter content.** A card kind's `seed:` is what a new card
  of it starts with, placeholders that print until replaced, and a template's
  `$seed.<kind>` replaces it. An `afmc_moa` section opens on DoDI 4000.19's own
  text, its heading and bracketed prompts and, for general provisions and
  financial details, the standard clauses, where it opened empty. A
  `usaf_memo@0.3.0` indorsement starts `ORG/SYMBOL` to `ORG/SYMBOL` over
  `FIRST M. LAST, Rank, USAF` and `Duty Title`, a `daf1206` continuation a
  category heading over a bullet, and each `classic_resume` section one
  placeholder row in the shape its list takes. The `af4141` and `daf4392` rows
  and `usaf_memo@0.2.0` seed nothing.

- **Every quill ships a root `example.md`**, one filled-in page of made-up
  values, where its examples stood. `quill.exampleDocument()` hands it out,
  studio opens a quill on it, and `npm test` fails a quill that ships none or
  whose example warns. `usaf_memo` and `usaf_letter` keep the 123d at Example
  AFB; `afmc_moa`'s writes out the DoDI 4000.19 boilerplate its body examples
  carried.

- **`cyber_ribbon_chart@0.0.1` and `afmc_moa@0.0.1` stop naming fonts they do
  not ship.** `"Figtree"` and `"times new roman"` each warned on every render;
  neither was ever drawn, so the pages are unchanged.

- **Studio and the site offer the templates.** `npm run dev` and `npm run site`
  pass `--templates templates`, so the head's **Templates…** opens any of them in
  the quill it names.

- **`usaf_memo@0.3.0` and `usaf_letter@0.1.0` set the tag line in Spectral
  SC.** It reads in small caps as Cinzel did and has an italic, so the plates
  no longer override the packages' footer font with Nimbus Roman. Each
  package's `frontmatter.typ` names `"Spectral SC"` where upstream names
  `"cinzel"`, a patch outside upstream. Only the regular and italic faces ship,
  with their hinting stripped, so `**bold**` in a tag line prints regular, and
  the field's description says so. Cinzel and `CopperplateCC-Heavy.otf`, which
  neither quill drew, leave both.


## v0.33.0 - 2026-09-27

Every quill now needs `@quillmark/wasm` 0.116 or later to load, so a consumer
takes this release and that wasm together. New: `usaf_letter@0.1.0`, the
official templates under `templates/`, and an authority line on
`usaf_memo@0.3.0`. A blank `usaf_memo@0.3.0` date now prints a fillable field
for the signer instead of the compile date.

- **`usaf_memo@0.3.0` and `usaf_letter@0.1.0` examples are one worked
  document each.** Every `example:` and the body example's roster is a
  realistic value from a single fictional unit (the 123d, at Example AFB)
  rather than a fill-in pattern like `ORG/SYMBOL`, `FIRST M. LAST, Rank,
  USAF` or `HEADQUARTERS [UNIT NAME]`, so studio's **Fill examples** sets a
  memo and a letter a reader can judge. Patterns stay in the descriptions,
  which are instructions. No `default:` changes, so every document renders as
  before.

- **`cyber_ribbon_chart@0.0.1` examples agree with themselves.** A
  qualification's `detail` example is a year, which fits all four matrices
  that share it; the Higher Level Reviewer's field example is `#1/45 Capts`,
  as in the stratifications example.

- **cyber_ribbon_chart: examples describe a whole chart again.** Duty title,
  advanced degree, date of rank, date arrived station, three vectors with
  tours, three years of stratifications, awards, certifications and a
  deployment each carry an `example:`, after the SME's worked chart. A new
  document still opens blank: 0.116 seeds no example, so they reach the
  blueprint's `# e.g.` lines, the editor's placeholders, and studio's **Fill
  examples**.

- **Ship Tongue to Quill's official templates under `templates/`.** Eight
  starter documents and the `templates.json` manifest naming them move here
  from the web app, exported as `@airmark/quiver/templates/*`: the USAF and
  USSF memos, the LOC rebuttal, the pass request, the appointment letter, and
  AF Form 4141, DAF Form 4392 and DAF Form 1206. The manifest has no
  `production` flag; every entry is live. `npm test` renders each against the
  quiver and fails on any warning.

- **Take `@quillmark/wasm` 0.116.0, `quillkit` 0.9.0 and `@quillmark/quiver`
  0.30.0. Every quill now needs wasm 0.116 or later to load.** 0.116 reads a
  label as a top-level `title` beside `description` and refuses `ui.title` and
  `body.unsupported`, so every quill but `usaf_letter@0.1.0` failed to load
  under it. Each literal `ui.title` moves to its field's or card kind's
  `title`, in every version, published ones included; a 0.115 engine refuses
  that key, so this quiver and a consumer's wasm move together. The `{field}`
  row titles on `classic_resume@0.0.1` and `cyber_ribbon_chart@0.0.1` go, 0.116
  having no templated title, and so does both prototypes' `body.unsupported`.
  Every design fixture, and every quill's 0.115 blueprint, renders the same
  pages as before. 0.116 seeds no `example:`, so a new document opens with
  every field and body empty rather than filled with the examples;
  `cyber_ribbon_chart@0.0.1`'s three blank vectors become the field's
  `default:` so a new chart still opens on them.

- **`daf4392@0.1.0` declares `briefer_name` and `briefer_grade`.** The plate
  printed both when a document wrote them, but `Quill.yaml` never named them,
  so the editor offered no control for the briefer and 0.116 warns
  `validation::unknown_field` on each. Every document renders as before.

- **`cyber_ribbon_chart@0.0.1` moves the Maj board to YG+8, opens a new
  document blank, and names the Higher Level Reviewer's stratification**
  (#169). The quill is a prototype, so 0.0.1 changes in place. The board
  shares a column with IDE 1st look. In a window over twelve years the board
  and look chips take 2pt of side padding rather than 3.5pt, which keeps "Maj
  board" on one line at eighteen years. A new document opens as a blank
  planning sheet: three empty vectors marked Primary, Alternate and Backup,
  and no duty title, degree, stratifications, awards, certifications or
  deployments. A stratification row's `duty_strat` and `senior_rater_strat`
  become `rater_strat` and `hlr_strat`, and the examples and descriptions
  write a stratification `#1/14`. A document still using the old keys loads
  and renders, warning `validation::unknown_field` at each old key, and prints
  each stratification year with nothing beside it. The four qualifications
  matrices declare `ui.compact`, so the editor lays each checklist out in as
  many columns as the width allows.

- **`usaf_memo@0.3.0` and `usaf_letter@0.1.0` set the tag line in the body
  font, not Cinzel.** Cinzel has no italic, so `*italics*` in the footer motto
  printed upright. Each plate now wraps the tag line in the body font, which overrides
  the package's Cinzel and has real italic and bold faces. Every tag line
  changes typeface, including one with no emphasis. It keeps its size, color
  and position.

- **`usaf_memo@0.3.0` leaves a blank memo date fillable.** A memo is dated
  when it is signed, so a blank `date` now prints an empty PDF text field for
  the signer, as a blank indorsement date already did, instead of the compile
  date. An indorsement header that restates the memo, `separate_page` or pushed
  to a page of its own, leaves a blank memo date out: `1st Ind to 12 FTW/CC,
  Subject`.

- **`usaf_memo@0.3.0`'s blank dates no longer move the page.** The fill-in slot
  stood `1em` above the baseline where a line of text stands a cap-height, so a
  blank indorsement date pushed everything below its header line down 4pt.
  Both dates' slots are now built in `plate.typ`, a cap-height tall, and a
  document lays out the same whether its dates are filled or blank. The widget
  is set in Times at the body size and sized to the longest date.

- **Add `usaf_letter@0.1.0`, the USAF / DAF Personal Letter, per AFH 33-337.**
  Its package shares `usaf_memo@0.3.0`'s `config.typ`, `utils.typ` and
  `primitives.typ` byte for byte, so the letter takes the memo's letterhead,
  signature block and closing elements as they are, the backmatter
  continuation note among them. As the memo does, it prints a seal on every
  letter and keeps the body's last block, where it is short, with the
  signature block so the signature never opens a page alone, whether that
  block is a paragraph, a list, a block quote, a table or a code block. Each of those containers
  stands a blank line off the paragraph before it, as one paragraph does from
  the next. A blank date prints an empty PDF text
  field for the signer rather than the compile date, and the page lays out the
  same whether the date is filled or blank.

- **Take `@quillmark/wasm` 0.115.0, `quillkit` 0.7.0 and `@quillmark/quiver`
  0.29.0.** Every quill loads and renders as before; no quill declares a
  `matrix`, a `ui.layout: table` or an array `max:`, so the contract changes to
  those reach nothing here. Four card kinds now load with a
  `quill::bodiless_card_kind` warning, each a bodiless repeated row the loader
  would have as an `array<object>` on its parent card: `af4141@0.1.0`'s
  `experience`, `daf4392@0.1.0`'s `itinerary`, and `cyber_ribbon_chart@0.0.1`'s
  `vector` and `tour`. They stay cards until a new version of each remodels
  them. The studio client now carries wasm 0.115.0 as well.

- **`cyber_ribbon_chart@0.0.1` and `classic_resume@0.0.1` carry their data as
  rows, reshaped in place while both are prototypes.** The ribbon chart's
  `vector` and `tour` cards become `vectors` on `main` (at most three, each with
  a `tours` table), and `qualifications` becomes a typed dictionary of four
  `matrix` fields, one per printed column, so the vocabulary is declared once
  and `check_vocabulary.mjs` goes. The resume's `section` and `entry` cards
  become one card kind per section — `summary`, `experience`, `education`,
  `projects`, `skills`, `certifications`, `other` — each holding its own rows,
  with what sits under an entry as one `richtext` cell, `details`, where a
  heading sets as a bold line outside the PDF outline; `topic` and
  `dated | linked` go. Documents written against either earlier shape no longer
  load; both fixtures render byte for byte as before.

- **Take `@quillmark/wasm` 0.113.0, `quillkit` 0.6.0 and `@quillmark/quiver`
  0.28.0.** `Quill::from_tree` now refuses a `ui.group` whose card has no
  `ui.groups` registry (`quill::implicit_group`). Two cards already used a
  group that way: `classic_resume@0.0.1`'s section (`heading`) and
  `afmc_moa@0.0.1`'s attachment (`attachment`). Each now declares the group it
  already used. Nothing renders differently. The rest of the floor — closed
  content vocabularies, every `~~~` a card, `pdfform` becoming `acroform` —
  reaches no plate here. The studio client now carries wasm 0.113.0 as well, so
  what it draws and what `quillkit test` renders stand on one version.

- **`classic_resume@0.0.1` is two kinds: a section and an entry.** The section's
  `topic` is the world — Experience, Education, Projects and Other take the
  entry cards that follow; Skills and Certifications are the list on the
  section card; Summary is the heading plus the body — and the entry's `form`
  is dated or linked. `project`, `item_list` and `labeled_list` are gone; a
  job, a degree and a project are one row whose chrome follows the section.

- **`usaf_memo@0.3.0` prints a seal on every memorandum** (#146). `letterhead_seal`
  had a third state its `values:` did not name: the description said "Leave
  blank for no seal", an explicit `""` reached the plate and printed none, and
  an omitted field took `dow`. Both are blank to an author, and only one of
  them removed the seal. The seal is not optional, so the plate treats the
  blank as the default and prints DoW, and the description names the two seals
  and nothing else. `dod` is unchanged.

- **`usaf_memo@0.3.0`'s vendored `src/` is a verbatim copy of upstream.** Every
  `.typ` file matches `tonguetoquill/typst-usaf-memo` byte for byte, so a sync
  is a copy rather than a translation, and an upstream fix can no longer be
  mistranslated on the way in. Three patches later in this release stand
  outside upstream: `frontmatter.typ`'s `date-field` and `indorsement.typ`'s
  header without a blank memo date, below, and `primitives.typ`'s split of a
  closing list taller than a page, above.

  The two adaptations that stood in the way are gone. Public parameters take
  upstream's `kebab-case` spelling: `plate.typ` already maps `Quill.yaml` fields
  to package parameters, and the two are separate namespaces that merely shared
  a spelling, so only the parameter half moved — 20 names in the plate and 8 in
  the design fixtures. `Quill.yaml` is untouched, its fields stay `snake_case`,
  and so do the plate's own locals and the schema paths a fill-in widget is
  addressed by (`field: "signature_block"`). The quillmark-specific comments go
  with upstream's own: what a quill hands the package is described in
  `Quill.yaml` and `plate.typ`, which is where a reader of either looks.

  This leaves `usaf_memo`'s package spelled unlike the quiver's other four,
  which is the trade. Those four are authored here and have no upstream to
  match, so their spelling costs nothing; this one is a vendored fork, and its
  spelling cost a hand translation of every upstream change.

  No ink moves. The closing-section fixture renders the same pages, hash for
  hash, across both page-break variants.

  `usaf_memo@0.2.0` vendors its own older package and is untouched.

- **`usaf_memo@0.3.0` says which `action` value a coordinating official
  writes** (#145). The description taught that an earlier indorsement "reads
  Concur/Nonconcur" and left the author to write `concur`, which `values:`
  refuses. It now says to write `approve` or `disapprove` at every place in the
  chain, and that the printed pair follows the place: `approve` is Concur on a
  coordinating indorsement and Approve on the last. Nothing renders differently.

- **`usaf_memo@0.3.0`: a backmatter list running onto the next page says so on
  the page it leaves.** AFH 33-337 wants the note there — "3 Attachments (listed
  on next page):", or the neutral "(continued on next page)" for `cc:` and
  `DISTRIBUTION:`. It is decided by reading the page the section landed on
  instead of predicting it from inside the section, which reported the top of
  the page it had already moved to and so never fired. Each closing block
  reserves the following section's lead-in and note line as breaking height and
  reclaims it immediately, so the note is guaranteed room on the departing page;
  where that reservation does not fit, the signature block travels with its
  sections rather than stranding them. Ported from upstream
  [typst-usaf-memo#53](https://github.com/tonguetoquill/typst-usaf-memo/pull/53),
  leaving the three touched functions code-identical to upstream.

  A memorandum whose signature block ends within about three lines of the bottom
  margin, with backmatter below it, now moves that block to the next page with
  its sections. Nothing else moves: where no section splits, layout is unchanged.
  A section taller than a page still breaks where the page ends, and the
  section below it measures its note from where it ends.

  The vendored manifest requires Typst 0.15.1, matching the compiler the quiver's
  wasm runtime already provides.

- **`usaf_memo@0.3.0` vendors `tonguetoquill-usaf-memo` 5.0.0, upstream's own.**
  The vendored copy had drifted from `tonguetoquill/typst-usaf-memo`, and
  upstream is where the package is authored, so upstream wins each difference:
  `authority-line` is renamed `format-authority-line`; `date-placeholder-slot`
  takes its widget by name and rules the slot's baseline when given none, for a
  date written by hand; the two inlined line-stride measurements call the
  `line-stride()` helper they duplicated; a local in `frontmatter` is inlined;
  and `render-backmatter-section` drops its explicit `pagebreak()` for
  `block(breakable: false, ..)`.

  **That last one moves every memorandum with an attachment, cc, or
  distribution list.** A bare emission skipped `block.above`, so the gap below
  the signature block measured 35.83pt where every other blank-line gap in a
  memorandum is a whole number of line strides; it is 41.83pt now, three
  strides, and the gap after an enumerated attachment list is 27.89pt where it
  was 21.89pt. Both are the spec-correct values. `Cinzel[wght].ttf` gives way to
  upstream's static `Cinzel-Regular.ttf`, which renders the same glyphs at the
  same positions and does not draw typst 0.14's warning that variable fonts may
  render incorrectly.

  It also carries upstream's defect in that function. AFH 33-337 wants a list
  running onto the next page to say so on the page it leaves; the note is
  computed from a fit test that cannot be reached once the section has moved,
  since the section carries `here()` with it and then measures against a full
  empty page. The note is due only where the signature block and the list fall
  on different pages — a body long enough to push the list over, short enough
  to keep the signature back. Across a sweep of that band the note printed for
  the first half of it before this sync and nowhere in it after. Fixed by the
  first entry above, which ships in the same release.

  Every `.typ` file is code-identical to upstream. Two adaptations survived this
  sync — `snake_case` public parameters, and comments naming what a quill hands
  the package — and the entry above drops both.

  The manifest declares 5.0.0 rather than 4.0.0, which the plate's import
  follows; its `[template]` section is dropped, having named a `template/`
  directory and thumbnail the vendored copy does not ship.

- **`usaf_memo@0.3.0` keeps the closing sections out of the body rebuild.**
  `mainmatter` renders through a buffer: `render-body` lays the content out
  hidden, collects each paragraph, table, and block quote, and emits that
  buffer in document order with AFH 33-337 numbering assigned. Everything the
  buffer does not hold — the `place`, the measured gaps, the 4.5-inch pad a
  signature block is made of — is dropped on the way through. That is the right
  treatment for a body and the wrong one for anything else, and applied as a
  show rule, `#show: mainmatter`, the rest of the document is what it gets:
  `backmatter` and every `indorsement` went through it too. The signature
  blocks landed at the left margin without their anchors, the attachment and
  cc labels and the indorsement headers vanished, and the lines that survived
  took body paragraph numbers — in a memo with one indorsement, the memo's own
  signature block disappeared and the indorsement's became paragraphs 3 and 4.
  A closing section carrying a page break did not render wrong so much as not
  render: the rebuild lays its content out inside a `place`, where Typst rejects
  a `pagebreak` outright, so `backmatter(leading-pagebreak: true)` and any
  `separate_page` indorsement failed the compile.

  The two halves have to part before the rebuild rather than be filtered
  during it, since by then the geometry is already gone. `backmatter` and
  `indorsement` label what they return, and `mainmatter` splits its content at
  the first marker: what precedes it goes to `render-body`, what follows
  reaches the page untouched. Everything from the marker on stays together,
  prose written between two closing sections included — past the signature
  block a memorandum's body is over. Three shapes carry a marker and all three
  are read: a direct child, the whole of what the show rule was handed where a
  closing section is all there is, and the `child` of the `styled` element a
  `set` or `show` rule written after `#show: mainmatter` wraps the remainder
  in — that last one being the shape an ordinary `#set par(..)` produces, and
  the one whose absence left the bug fully reachable.

  The plate calls `#mainmatter[…]`, which has no marker to split at and renders
  exactly as before, so nothing this quiver produces moves. The fix is for the
  package's own callers — the form `lib.typ` documents — and the same one
  landed upstream in `tonguetoquill/typst-usaf-memo`.
  `design/usaf_memo/check_closing_sections.mjs` renders one memorandum in each
  of those shapes and requires the pages to agree, which `quillkit test` cannot
  do: every plate in `quills/` uses the function form.

- **The `usaf_memo` packages are Apache-2.0.** Both vendored copies of
  `tonguetoquill-usaf-memo` carried MIT while every other quill's package,
  `package.json`, and the README said Apache-2.0. Upstream relicensed the
  package, so each copy now takes that LICENSE and the `Apache-2.0` SPDX
  identifier in `typst.toml` — `usaf_memo/0.2.0` included, since a published
  version's distributed copies keep the terms they were received under and
  leaving the file MIT would only misdeclare the license from here on. No
  `.typ` source under `0.2.0` is touched and nothing it renders moves. The
  bundled fonts keep their own upstream terms, as do the seals under
  `quills/usaf_memo/*/assets/`.

- **`usaf_memo@0.3.0` takes an authority line.** AFH 33-337's closing section
  opens with an element the quill had no field for: the authority line, which
  tells the reader the signer acted for the commander, the command section, or
  the headquarters. `authority_line` now carries it — on the memo, and on each
  indorsement, which closes with a signature of its own. The handbook places it
  "in uppercase on the second line below the last line of the text and 4.5
  inches from the left edge", and then measures the signature from it rather
  than from the body: "if the authority line is used, type the signature element
  five lines below the authority line." So `render-signature-block` renders it,
  as the one place that knows where the block's anchor landed — it shares that
  anchor, joins the widest-line test that shifts a long block left, and rides
  inside the same unbreakable block, since an authority line stranded above a
  page break from the signature it authorizes is the split the block exists to
  prevent. The field is uppercased for the author, and blank is no line at all:
  that is the ordinary memo, the one the commander signs, where the handbook
  forbids the line outright.

  What that primitive takes is the slot rather than the element. AFH 33-337
  seats a personal letter's complimentary close in exactly the same place under
  exactly the same rule — "'Sincerely' on the second line below the text and 4.5
  inches from the left edge", the signature "on the fifth line below and aligned
  with the complimentary close" — while barring the authority line from letters
  outright: "The authority line is not used for Personal Letters." One geometry,
  two occupants that never co-occur. So the parameter is `closing-line`, either
  may fill it, and casing stays with the element that has an opinion about it:
  `format-authority-line()` uppercases the memo's, and "Sincerely" would not be. The
  schema field stays `authority_line` — this quill renders memoranda, whose slot
  admits one occupant, and a letter would be its own quill with its own field
  over the same primitive.

- **The version moves past a release** (#100). After `v0.32.2` was tagged,
  `package.json` stayed at `0.32.2` through every commit that followed, so a
  consumer installing from a git ref reported the published tarball's version
  with different contents. `release.yml` now opens the next patch on `main` as
  `X.Y.(Z+1)-dev` once a final release is tagged, and `release-prepare.yml`
  bumps from it: `patch` drops the suffix, `minor` takes the next minor. A
  release candidate leaves the version at its `-rc.N`, where the RC loop reads
  it. The seeded changelog skips the `chore: open` commit.


## v0.32.2 - 2026-08-27

- fix(usaf_memo): keep the signing widget in the blank lines above the signature block
- Take quillkit 0.5.4 and quiver 0.27.0
- Take @quillmark/wasm 0.110.0 (#130)
- Move date above signature block


## v0.32.1 - 2026-08-24

- feat(usaf_memo): file the date under Addressing, and give the automatic one a region (#128)
- feat(usaf_memo): typeset the block quote as the body's unlabeled block (#127)
- Take quillkit 0.5.3 and quiver 0.26.0, on wasm 0.109.0 (#126)
- fix(usaf_memo): decline the block quote rather than mis-number it (#125)
- feat(usaf_memo): take subject and attachments as richtext (#122)
- Take quillkit 0.5.2 and quiver 0.25.0, on wasm 0.108.3 (#121)


## v0.32.0 - 2026-08-20

- Take quillkit 0.5.1, on wasm 0.108.1 (#119)
- Take quillkit 0.5.0 for the studio
- feat(usaf_memo): make classification a variant container, on quillmark 0.108
- feat(usaf_memo): derive indorsement action wording, underline the choice


## v0.32.0–v0.32.2 notes

- **`usaf_memo@0.3.0` keeps the signing widget in the blank lines above the
  signature block.** Since #113 moved the four blank lines inside the
  unbreakable block, `render-signature-block` has emitted `v(gap)` and then
  `place`d the widget: `place` anchors at the current flow position, so the
  widget anchored at the first name line and painted down over the printed
  signature block. It is now placed before the gap is emitted and offset to
  the bottom of the gap, so it ends where the printed name begins, and the
  same code path carries every indorsement's widget. The plate sizes the
  widget to two and a half lines (the helper's default is 50pt, the whole
  gap) so the line and a half above it stays clear of the body text; the
  block itself stays on AFH 33-337's fifth line below the text. Nothing else
  moves: the printed memo is pixel-identical, only the widget rectangle
  changes.

- **Take `@quillmark/wasm` 0.110.0.** `Quill::validate` refuses only what the
  render floor refuses, and the difference lands here: `usaf_memo@0.2.0` declares
  `letterhead_caption` an `array`, and the bare scalar a starter template spells
  it with — a valid one-element list everywhere the document renders — audited as
  fatally `validation::type_mismatch` on every document seeded from that template.
  It audits clean, and a fatal `validation::*` now means the document does not
  render. Two codes move with the rule: a value the render floor adopts raises
  nothing where it raised `type_mismatch`, and a bare scalar stringified into an
  `enum` field is domain-checked on that string, so a spelling outside `values:`
  is `validation::enum_violation` where it was silent. The release's other half is
  a writer's obligation on the content seam and reaches no plate: a quill reads a
  container path and writes none.

- **Take `quillkit` 0.5.4 and `@quillmark/quiver` 0.27.0.** The gate already
  rendered on wasm 0.110.0, resolving whatever this collection's tree holds; the
  studio client renders through the copies it was built with, and those were the
  0.109.0 stack. Both now stand on one version, so what the studio draws and what
  `quillkit test` renders agree. Nothing in a quill moves for either.

- **`usaf_memo@0.3.0` drops the `box` around its date claim.**
  [birdorbs/quillmark#1375](https://github.com/birdorbs/quillmark/pull/1375)
  makes a `field-region` claim around inline content layout-neutral: each of the
  helper's two markers had trailed a space into the inline flow, 5.43pt across
  the pair at 12pt. `usaf_memo@0.3.0`'s date claim needed a `box` to absorb that,
  and the box is now redundant, so it goes: the claim renders pixel-identical
  without it, and drops the one-line constraint a box imposes.

- **`usaf_memo@0.3.0` gives the automatic date a preview region.** A blank
  `date` means today's, and until now the plate let `frontmatter` fill it from
  its own `datetime.today()`. Package-born ink carries no schema address, so the
  one date a memo never types was the one date a preview could not click: an
  editor could route to every other field and not to that one. The plate stamps
  today itself and wraps the stamp in the helper's `field-region("date", ..)`,
  which claims the ink for the field on both placements — the heading and the
  indorsement header that re-inks it through `original_date`. The render is
  unchanged: against an authored same-day date, page 1 is pixel-identical and
  page 2 differs by four pixels of one gray level.
  - The stamp is markup rather than the `str` `.display()` returns, because a
    `str` off a function call carries no source position and unpositioned ink
    is unclaimable.

- **`usaf_memo@0.3.0` files the date under Addressing.** The memo's `date` and
  the `indorsement` card's `date` both move from the `additional` group to the
  end of `addressing`, where they sit below the signature block. A date is part
  of who-to-whom-and-when, not a formatting knob, and both editors now read in
  the order AFH 33-337 lays the page out: recipients, sender, subject, signer,
  date. Field order is declaration order, so the move is the declaration's
  position; nothing about either field's type, default, or render changes.

- **`usaf_memo@0.3.0` typesets the block quote as the body's unlabeled block**
  (#123). AFH 33-337 numbers every paragraph and letters every subparagraph, and
  a memorandum sometimes has to hold lines that are neither — a roster of names,
  an address, a quoted passage. A `>` block is where an author says so:
  `render-body` captures it and emits its content verbatim in the second pass,
  so nothing inside it takes a number, a letter, or a bullet, and the paragraphs
  around it keep the numbering they had. `main.body` and the `indorsement` card
  body no longer declare `unsupported: [quote]`, so a body holding one stops
  drawing `plate::unsupported_construct`. A body with no block quote renders
  byte-identically.
  - This supersedes the decline that stood in this section: a quote used to be
    dropped, and before that it was silently swallowed into a numbered
    paragraph. What was blocking is fixed upstream — under `@quillmark/wasm`
    0.109.0 a container inside a list item no longer terminates the list, so a
    quote nests inside `item(body: ..)`, its siblings keep their nesting, and
    the level the capture records is trustworthy. A quote inside a subparagraph
    therefore hangs under that subparagraph's text; one at top level sits flush
    at the left margin.
  - Two things are imposed on the quote, both so it reads as authored: it is
    block-indented to that offset rather than first-line-indented like a
    continuation, since its line structure is the point; and its own paragraphs
    are spaced by a blank line, because `par.leading` and `par.spacing` are both
    half an em here and a paragraph break would otherwise land as an ordinary
    line break. Typst's own block-quote framing (padding, attribution) is
    dropped with the element.
  - Line breaks inside a quote are the Markdown ones: a soft break joins, a hard
    break (a trailing backslash, or two trailing spaces) breaks. That is settled
    in `from_markdown` before any plate is reached — `> A\n> B` parses as the
    single line `A B` — so a roster ends each of its lines with a backslash. The
    seeded body example shows it.
  - This is the unlabeled-block escape hatch #124 went looking for, and now the
    only one that reaches the page. A fenced block was the standing answer, but
    it does not render at all: a block `raw` is neither a paragraph nor a table,
    so no rule in `render-body`'s capture pass buffers it and the hidden first
    pass swallows it whole — the same silent drop the quote used to take. That
    is untouched here and still open.

- **`usaf_memo@0.3.0` takes `subject` and `attachments` as `richtext`.** Both
  fields carry citations, and AFH 33-337 italicizes publication titles wherever
  they appear. `references` has accepted emphasis since 0.2.0, so until now an
  author could italicize a title in the references block and not in the
  attachment entry naming the same publication — nor in the subject line, which
  is where a lone reference prints, in parentheses and in italics, immediately
  beside a subject that could not match it. Both fields now take standard
  Markdown emphasis, and their descriptions say so in the wording `references`
  uses. A Markdown link lowers to a real PDF link annotation, drawn unstyled, so
  a linked attachment is clickable in the PDF and unchanged on paper.
  - Rendering of text that carries no marks is byte-identical: the seeded
    example and a filled memo both pixel-match their `plaintext` renders, and
    `main.subject` and `main.attachments[i]` keep their regions, so the
    cross-navigation 0.3.0 was minted for is unaffected.
  - One shape changes. A content field rests at its codec's canonical form, so
    `attachments` now serializes as a content object (`text:` beside a `marks:`
    list) in the seeded blueprint and in any document re-serialized after
    `quill.parse` — the shape `references` has always rested at. `subject` stays
    a scalar in the blueprint, since its `!must_fill` marker skips the codec,
    and rests as an object once filled and written back. Documents need no
    migration: an authored `subject:` or `attachments:` string still parses.

- **`usaf_memo@0.3.0`'s CUI block is a variant of `classification`, not four
  fields beside it.** `classification` declares a `CUI` variant, so it rests as
  a container: the marking is `classification.value`, and the four cells that
  exist only in the CUI world sit under it with their `cui_` prefix dropped.
  A document selecting CUI moves its four keys in:

  ```yaml
  # Before
  classification: CUI
  cui_controlled_by: SAF/AA
  cui_poc: Capt J. Smith, DSN 555-1234
  cui_category: PRVCY
  cui_limited_dissemination: FEDONLY

  # After
  classification:
    value: CUI
    controlled_by: SAF/AA
    poc: Capt J. Smith, DSN 555-1234
    category: PRVCY
    limited_dissemination: FEDONLY
  ```

  A stale key reaches nothing and draws no diagnostic — the plate reads the
  container — so sweep with `quill.validate(doc)` rather than a render diff:
  `controlled_by` and `poc` carry no `default:` and are therefore obliged in
  the CUI world, which is what DoDM 5200.48 requires and what the flat spelling
  could state only in prose. Every other world is unchanged, and the bare
  `classification: CUI` spelling stays valid for a memo carrying no CUI answers.
  `dissemination` keeps its place beside the container: it is the banner's
  suffix on a classified memo as much as on a CUI one.

- **Migrate to `@quillmark/wasm` 0.108, `@quillmark/quiver` 0.24 and `quillkit`
  0.4.** A `date` field now reaches a plate as a native Typst `datetime`, so
  the `(value:, display:)` wrapper every quill dispatched on is gone. Where a
  package inks the date, the plate hands it `display("<field>", pattern)` — the
  field's content projection, whose glyphs keep their schema address however
  deep the package formats it — so the memo date, each indorsement's signing
  date, and the MOA's mid-point review date stay click-to-edit. Both memo
  packages export the pattern they print (`date-pattern`) rather than have the
  plate restate it.

- **An indorsement's action line now words itself, and marks the choice with an
  underline.** `$cards.indorsement.<n>.action` no longer asks which pair of
  options to print — it carries only the decision (`approve`, `disapprove`, or
  `undecided`), and `usaf_memo@0.3.0` derives the wording from the
  indorsement's place in the chain: the last indorsement is the approval
  authority and reads Approve / Disapprove, every one before it is a
  coordinating official and reads Concur / Nonconcur. The `concur`,
  `nonconcur`, and `undecided_concur` values are gone; a card carrying one now
  fails validation and should be re-pointed at the matching decision
  (`concur` → `approve`, `nonconcur` → `disapprove`, `undecided_concur` →
  `undecided`). Blank still hides the line entirely. The selected option is
  also underlined rather than enclosed in a rounded box, which in a rendered
  PDF read as a fillable form widget sitting among the real ones; the rejected
  option is still struck out.



## v0.31.0 - 2026-08-14

- chore: migrate to @quillmark/wasm 0.105 and quiver 0.23
- chore(afmc_moa): version the quill 0.0.1
- refactor(afmc_moa): use plaintext/richtext for text fields instead of string
- fix(afmc_moa): correct attachment lettering, date formatting, and naming
- fix(MOAs): tighten nested indent taper further
- fix(MOAs): stop over-indenting nested body paragraphs
- feat(MOAs): make Financial Details its own card, in document order
- feat(MOAs): model every example on DoDI 4000.19 Figure 1
- fix(usaf_memo): stop indorsement signatures orphaning onto their own page (#113)
- usaf_memo: make an undated indorsement's date a fillable PDF field (#111)
- feat(MOAs): split remaining standard sections into their own cards
- feat(MOAs): move background into its own card
- fix(MOAs): correct Quill.yaml schema and plate.typ data keys
- fix(MOAs): move mouDesign.md into version dir
- feat(MOAs): add MOA quill 0.1.0


## Unreleased

- Migrate to `@quillmark/wasm` 0.105 and `@quillmark/quiver` 0.23. Enum blanks
  are engine-supplied (`""` is no longer a `values:` member), so
  `classification` and `action` drop the empty member and keep `default: ""`;
  plates branch over `values ∪ blank` instead of treating an unanswered enum as
  the first variant.


## v0.30.0 - 2026-08-13

- feat(usaf_memo): merge letterhead_caption into letterhead_title (#109)


## v0.29.0 - 2026-08-13

- usaf_memo: mint 0.3.0, moving every prose field onto plaintext for region cross-navigation (#105)
- Update enum field syntax in Quill schemas (#106)
- usaf_memo: port #91, #92, #93 onto @quillmark/wasm 0.103 (#103)
- Ignore build output and refresh lockfile


## Unreleased

- **An undated indorsement now renders a fillable PDF field, not a rule.** The
  blank date slot in an indorsement header (`$cards.indorsement.<n>.date` left
  empty, the usual case since the endorser dates the memo when signing) is an
  empty AcroForm text box the endorser types into, replacing the 1in rule they
  had to write on by hand. It occupies exactly the rule's box — 1in wide, one
  line tall, sitting on the date's baseline — so surrounding layout is
  unchanged, and it is emitted only where a header prints a date slot: an
  indorsement carrying a date still prints that date, and an `informal`
  indorsement still has no header to date. The widget also carries the region
  the blank slot never had, so a click on it in a preview routes to the card's
  `date` field. Non-PDF output (SVG/PNG) renders the slot as blank space,
  where it previously drew the rule.
- **`usaf_memo@0.3.0` no longer strands an indorsement signature on a page of
  its own.** AFH 33-337 is explicit — "do not place the signature element on a
  continuation page by itself" — but the only thing holding a signature block to
  its text was a rule in the body renderer that made the closing element sticky
  when it measured under four lines. A body ending in anything longer, or in a
  table, had no anchor at all: when its last line fell within about five lines of
  the page foot, the four blank lines were consumed at the bottom of that page
  and the signature block opened the next one alone. Reproduced across a sweep of
  127 generated documents, which found it in fourteen: standard, `separate_page`
  and action-line indorsements, indorsement chains, and bodies closing on a
  table. The rule now keys on how much space relocating the element would cost
  rather than on a line count, so the closing element is sticky up to a third of
  the text block — long enough to cover the paragraphs and tables a memorandum
  actually ends on, short enough that a half-page block is still divided by the
  break as before (which leaves its own tail on the continuation page for the
  signature to sit under). Same sweep after the change: fourteen fixed, none
  regressed, and the seeded example plus the CUI, DAF and backmatter documents
  render pixel-identically.
- **The signing field no longer lands off the page with it.** The field is drawn
  over the blank lines above the printed name, and was positioned by reaching
  upward out of the signature block — into space belonging to the previous page
  whenever the block started at a top margin. It was painted over the page number
  and the classification banner in all eighteen documents where that happened.
  The four blank lines now sit inside the block, which is what the field is
  measured against, so it travels with the block onto whatever page that lands
  on. The gap above the signature is unchanged, and so is every one of the 771
  signature regions across the sweep.
- **Two cases stay the author's to structure around**, deliberately: each needs a
  Typst primitive that does not exist, and engineering around either costs more
  than it buys. Typst has no way to emit an author-facing warning (`warn` is not
  a binding), so the guidance lives in the schema and here rather than in a
  diagnostic.
  - A closing paragraph or table longer than a third of the text block — about
    fifteen lines at 12pt — is left to be divided by the page break, so if it
    happens to end within a few lines of the page foot its signature can still
    open a page alone. Keeping it sticky instead would relocate forty-odd lines
    and gut the page it left. The remedy is the one AFH 33-337 itself implies:
    split the closing paragraph. The budget is a fixed length, so smaller body
    type buys proportionally more lines.
  - An `informal` indorsement with no body and no action renders nothing but a
    signature block. A section with no text of its own cannot be tied to the text
    above it — Typst has no keep-with-previous, and the only mechanism that
    reaches backward risks stranding the *main* memorandum's signature, trading a
    degenerate case for a common one. Give such an indorsement a body or an
    action, or use `standard`, which prints a header that anchors it. The
    `format` field says so at the point the choice is made. Its signing field is
    now on the page with it either way.
- **`usaf_memo@0.3.0` takes the letterhead as one array.** `letterhead_caption`
  is folded into `letterhead_title`, which is now an ordered list of lines: the
  first is the department title, set larger, and the rest are the unit's
  organization lines beneath it. A one-line list renders the title alone; an
  empty list renders no letterhead text and raises nothing. This replaces a
  split whose two halves were always authored together and whose names gave no
  hint which line landed where. Breaking for documents pinned to `@0.3`, which
  0.3.0 shipped too recently to have many of; `@0.2` is untouched.
- **New quill version: `usaf_memo@0.3.0`.** Every prose field is now a content
  field (`plaintext`, or `richtext` where AFH 33-337 calls for emphasis), so its
  rendered glyphs carry schema-addressed regions and a preview can cross-navigate
  to the editor field a click landed on. A `string` field lowers into the data
  literal and places glyphs no region is keyed to; a content field lowers to a
  markup block whose spans the backend reads geometry from. Converted:
  `memo_for`, `memo_from`, `subject`, `signature_block`, `letterhead_title`,
  `letterhead_seal_subtitle`, `dissemination`,
  `cui_controlled_by`, `cui_category`, `cui_limited_dissemination`, `cui_poc`,
  `cc`, `distribution`, `attachments`, and the indorsement card's `from`, `for`,
  and `signature_block`. On the seeded example this takes the rendered document
  from 5 addressable fields to 24; on a document that fills the optional fields,
  from 10 to 35.
- The fields that stay non-content are the ones with nothing to navigate *to*:
  the controlled vocabularies (`classification`, `letterhead_seal`,
  `memo_style`, `format`, `action`), `font_size`, and the `date` fields, which
  already lower to click-to-edit value objects. `tag_line` and `references` were
  already `richtext` and are unchanged.
- `usaf_memo@0.2.0` is retained unchanged, so documents pinned to `@0.2` keep
  resolving and rendering exactly as before.
- Rendering is unchanged: across the seeded example and hand-built documents
  covering CUI markings, a Memorandum for Record, blank optionals, DAF style,
  inline and block references, and all three indorsement formats, output is
  pixel-identical apart from ±1 antialiasing where a value now sits in its own
  shaped run.


## v0.28.0 - 2026-08-11

- Upgrade to @quillmark/wasm 0.103, quiver 0.21, and quillkit 0.2 (#101)
- Bump quillkit to 0.1.1 (#98)
- Retire what the quillkit migration left behind (#97)
- Migrate to @quillmark/wasm 0.102 and quiver 0.19, and move the author's loop onto quillkit (#96)


## v0.27.0 - 2026-06-22

- usaf_memo: a standard indorsement that gets pushed onto a new page now automatically renders the separate-page identifying header (`Nth Ind to ORIG, DATE, SUBJECT`), and the header is kept together with its body/signature so it is never stranded or orphaned across a page break.
- Change indorsement date default from today to blank (#87)
- Standardize fonts across quills to NimbusRomNo9L (#86)
- Remove freedom250

## v0.26.0 - 2026-06-16

- Refactor CUI indicator block layout and styling (#82)


## v0.25.1 - 2026-06-10

- make fields in Additional section of Indorsement compact


## v0.25.0 - 2026-06-10

- Remove attachments and cc from usaf_memo indorsements (#79)
- Bump to @quillmark/wasm@0.90.0 and @quillmark/quiver@0.15.0


## v0.24.8 - 2026-06-08

- Remove attachments and cc from indorsements (usaf_memo) — AFH 33-337 does not define backmatter elements for indorsements


## v0.24.7 - 2026-06-07

- Remove body example for indorsements (usaf_memo)
- Replace Arimo font with Nimbus Roman No9 L (#77)


## v0.24.6 - 2026-06-05

- usaf_memo: order the Classification field group above Additional in the editor UI


## v0.24.5 - 2026-06-05

- Add adjustable letterhead emblem height for placement parity (#74)
- Swap Freedom250 emblem with Freedom250 + USAF 


## v0.24.4 - 2026-06-05

- chore: upgrade @quillmark/wasm to 0.88.0 and @quillmark/quiver to 0.13.0 (#72)


## v0.24.3 - 2026-06-03

- Fix CUI markings to comply with DoD CUI Registry (DoDM 5200.48) (#57)
- Add Liberation Mono font and configure monospace text rendering (#69)
- usaf_memo: make tag_line a Markdown field (#68)
- **Tag line is now a Markdown field** — `usaf_memo/0.2.0` `tag_line` changed
  from `string` to `markdown`. The organizational motto accepts standard
  Markdown emphasis (e.g. `*italics*`, `**bold**`). Existing plain-string tag
  lines continue to work unchanged.

## v0.24.2 - 2026-06-01

- usaf_memo: clarify that unclassified documents typically omit classification banner (#66)


## v0.24.1 - 2026-06-01

- fix(usaf-memo): wrap inline-reference in box() to prevent closing paren falling on new line (#64)

## v0.24.0 - 2026-06-01

- **References are now a Markdown field** — `usaf_memo/0.2.0` `references`
  items changed from `string` to `markdown`. Entries accept standard Markdown
  (e.g. `*Title*` for italic publication titles) and render as an
  auto-lettered `(a) (b) (c)` list per AFH 33-337. Existing plain-string
  references continue to work unchanged. (#55)
- **Single-reference rule** — when exactly one reference is supplied it is now
  rendered inline in parentheses after the SUBJECT line; the standalone
  References block only renders for two or more references, per AFH 33-337
  (`frontmatter.typ`, `primitives.typ`). (#54)
- Compatibility: `@quillmark/wasm` 0.87.0, `@quillmark/quiver` ^0.12.0.
  (#58, #59)
- CI: adopt the two-stage release workflow mirrored from quillmark. (#61)

## v0.23.0 - 2026-05-28

- Compatibility: `@quillmark/wasm` 0.85.0, which drops the `required` field
  axis in favor of the Endorsed / Must Fill model (a field is Must Fill iff it
  has no `default`). No quill schemas changed — all `required:` properties were
  already removed in the 0.84.0 migration. (#56)

## v0.22.1 - 2026-05-22

- Compatibility: `@quillmark/wasm` 0.84.0.

## v0.22.0 - 2026-05-22

- Compatibility: `@quillmark/wasm` 0.83.0. (#52)

## v0.21.0 - 2026-05-22

- Compatibility: migrate to `@quillmark/wasm` 0.82.0. (#51)

## v0.20.4 - 2026-05-19

- Pin the WASM peer dependency in `package-lock.json` and adjust spacing in
  `usaf_memo/0.2.0` `primitives.typ`. No rendering changes.

## v0.20.3 - 2026-05-19

- **Breaking default:** the Freedom 250 letterhead emblem is now opt-in. The
  runtime default for `freedom250` in `usaf_memo/0.2.0` (`plate.typ`) changed
  from `true` to `false`; set `freedom250: true` to keep the emblem.

## v0.20.2 - 2026-05-19

- Remove the `freedom250` schema default in `usaf_memo/0.2.0` (`Quill.yaml`) so
  the field is off unless explicitly enabled.
