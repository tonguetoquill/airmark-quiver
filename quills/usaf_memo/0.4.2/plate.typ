#import "@local/quillmark-helper:0.2.0" as qm
#import "@local/tonguetoquill-usaf-memo:5.3.0": (
  backmatter, date-pattern, frontmatter, indorsement, mainmatter,
)

#let addressing = qm.data.addressing
#let letterhead = qm.data.letterhead
#let classification = qm.data.classification
#let level = classification.level
#let additional = qm.data.additional

// The lines of a `shape: lines` value, for the package's fields that take one entry
// per line. Enter (a paragraph) and Shift+Enter (a line break) each end a line,
// and a blank line is dropped. A line is the value's own children, so its
// glyphs keep their spans and stay click-to-edit. A blank value is `""`.
#let lines(value) = {
  if type(value) == str { return if value.trim() == "" { () } else { (value,) } }
  let children = if value.func() == [].func() { value.children } else { (value,) }
  let out = ()
  let line = ()
  for child in children + (parbreak(),) {
    if child.func() in (linebreak, parbreak) {
      while line.len() > 0 and line.first().func() == [ ].func() { line = line.slice(1) }
      while line.len() > 0 and line.last().func() == [ ].func() { line = line.slice(0, -1) }
      if line.len() > 0 { out.push(line.join()) }
      line = ()
    } else {
      line.push(child)
    }
  }
  out
}

// A memo has no "no style" state, so the blank takes the package's default.
// Resolved once here: `frontmatter` and the date's pattern must agree.
#let memo_style = if additional.memo_style != "" { additional.memo_style } else { "usaf" }

// The letterhead's first line is the title, set larger; the rest are caption
// lines beneath it. A single line renders the title alone — the package skips
// a falsey caption. A blank value renders no letterhead text at all, silently:
// the block is `place`d, so an empty title leaves no glyphs and takes no space
// from the flow, and the seal stands alone.
#let letterhead_lines = lines(letterhead.letterhead_title)
#let memo_from = lines(addressing.memo_from)
#let cc = lines(additional.cc)
#let distribution = lines(additional.distribution)

// AFH 33-337 has the originator type IN TURN one line below the last Memo For
// address, so a last Memo For line reading IN TURN routes the memo in turn:
// the package sets that line itself, below the addresses, and gives each
// address a response field.
//
// IN TURN responses recorded in the document, by Memo For line. Each
// `in_turn` card names its office as Memo For reads it; the match
// ignores case and spacing, and a Memo For line that adds a name in parentheses
// after the office still matches. A card with no office yet is being filled in
// and prints nothing. A card for an office Memo For does not list, a second
// card for one office, or a card on a memo not routed IN TURN stops the render
// with a message naming the card, where printing would drop the response.
//
// AFH 33-337: the recipient strikes through its office, then types, signs or
// initials, and dates, and types "Concur," "Nonconcur," "Comments attached" or
// "Comments sent by separate correspondence to" next to the date. Comments go
// directly to the final addressee when the rest need not see them, so that is
// where separate correspondence is addressed.
#let plain(value) = upper(if type(value) == str { value } else { qm.str(value) }).replace(regex("\\s+"), " ").trim()
#let memo_for_lines = lines(addressing.memo_for)
#let in_turn = memo_for_lines.len() > 1 and plain(memo_for_lines.at(-1)) == "IN TURN"
#let memo_for = if in_turn { memo_for_lines.slice(0, -1) } else { memo_for_lines }
#let memo_for_keys = memo_for.map(plain)
#let in_turn_cards = (
  qm.data
    .at("$cards")
    .filter(card => card.at("$kind", default: none) == "in_turn")
    .filter(card => plain(card.response.office) != "")
)
#if in_turn_cards.len() > 0 and not in_turn {
  panic("An In turn card is on a memo not routed IN TURN. Add IN TURN as the last line of Memo For, or remove the card.")
}
#let in_turn_line(card) = {
  let office = plain(card.response.office)
  let line = memo_for_keys.position(key => key == office or key.starts-with(office + " "))
  if line == none {
    panic("The In turn response for " + office + " names an office that Memo For does not list.")
  }
  line
}
#let in_turn_lines = in_turn_cards.map(in_turn_line)
#for (i, line) in in_turn_lines.enumerate() {
  if in_turn_lines.slice(0, i).contains(line) {
    panic("Two In turn cards name " + memo_for_keys.at(line) + ". Keep one.")
  }
}
#let in_turn_text(response) = {
  let decision = (concur: "Concur", nonconcur: "Nonconcur").at(response.decision, default: none)
  let comments = (
    attached: "comments attached",
    separate: "comments sent by separate correspondence to " + memo_for_keys.at(-1, default: ""),
  ).at(response.comments, default: none)
  let answer = if decision != none and comments != none {
    decision + ", " + comments
  } else if decision != none {
    decision
  } else if comments != none {
    upper(comments.first()) + comments.slice(1)
  }
  let date = qm.ink(response, "date", date-pattern(memo-style: memo_style))
  let parts = ()
  if plain(response.initials) != "" { parts.push(box(response.initials)) }
  if date != none { parts.push(box(date)) }
  if answer != none { parts.push(answer) }
  if parts.len() > 0 { parts.join([, ]) }
}
#let in_turn_responses = memo_for.enumerate().map(((line, _)) => {
  let at = in_turn_lines.position(found => found == line)
  if at == none { none } else { in_turn_text(in_turn_cards.at(at).response) }
})

// Body text size, in points. Also the height of a blank date's fill-in widget.
#let body_font_size = additional.font_size * 1pt

// The subject titles the PDF, which a screen reader announces on opening.
#let subject_text = qm.str(addressing.subject).trim()
#set document(title: if subject_text == "" { "Memorandum" } else { subject_text })

// A blank date's fill-in slot: an empty AcroForm text box the signer types the
// date into, set in the body face, the value flush right in the date line's
// slot as the printed date would sit. Wide enough for the longest date either
// style prints, "September 30, 2026", which runs 8em in the body face.
//
// The slot is built here rather than through the package's
// `date-placeholder-slot`: that slot stands `1em` above the baseline, and a
// text line only a cap-height, so a blank date grew its line and pushed
// everything below it down. This one claims exactly a cap-height, the extent of
// a printed date, and the widget overhangs it about the line's middle, taking
// no room from the flow.
#let date_slot_width = body_font_size * 8.5
#let date_slot(name, field) = context box(
  width: date_slot_width,
  height: measure[0].height,
  place(horizon + left, qm.form-field(
    name,
    type: "text",
    width: date_slot_width,
    height: body_font_size,
    field: field,
    font: "times",
    size: body_font_size,
    align: "right",
  )),
)

#show: frontmatter.with(
  letterhead-title: letterhead_lines.at(0, default: ""),
  letterhead-caption: if letterhead_lines.len() > 1 { letterhead_lines.slice(1) } else { () },
  letterhead-seal-subtitle: letterhead.letterhead_seal_subtitle,
  // A memo has no seal-less state, so the blank takes the default, DoW.
  letterhead-seal: if letterhead.letterhead_seal == "dod" {
    image("assets/dod_seal.png", alt: "Department of Defense seal")
  } else {
    image("assets/dow_seal.png", alt: "Department of War seal")
  },

  // Date. `data.date` is the native `datetime` and would render identically,
  // but its ink would be born inside the package and carry no schema address.
  // `qm.ink` places the field's *content* projection instead: the glyphs are
  // born in the generated helper, so the memo date stays click-to-edit however
  // deep the package formats it.
  //
  // A blank date is left for the signer: a memo is dated when it is signed,
  // which is generally not when it is rendered, so the slot is fillable rather
  // than stamped with the compile date.
  date: qm.ink(addressing, "date", date-pattern(memo-style: memo_style)),
  date-field: date_slot("Date", addressing.at("$path") + "date"),

  memo-for: memo_for,

  // A memo with no FROM line is a Memorandum for Record.
  ..if memo_from.len() > 0 { (memo-from: memo_from) },

  subject: addressing.subject,

  ..if additional.references.len() > 0 { (references: additional.references) },

  footer-tag-line: letterhead.tag_line,

  // The blank reads as no banner, which is what the package's own
  // `classification-level: none` default means.
  classification-level: level.value,

  dissemination: classification.dissemination,

  // CUI designation indicator block fields (DoDM 5200.48). `classification.level`
  // declares a `CUI` variant, so these four exist only where the discriminant
  // reads CUI, and the branch is what makes reading them total: inside it every
  // declared field of that world is present, outside it none is. The package's
  // own `cui_*: none` defaults cover the worlds that omit them.
  ..if level.value == "CUI" {
    (
      cui-controlled-by: level.controlled_by,
      cui-category: level.category,
      cui-limited-dissemination: level.limited_dissemination,
      cui-poc: level.poc,
    )
  },

  memo-style: memo_style,

  hints: qm.hints,

  font-size: body_font_size,

  // One recipient per line; the package's own default is three columns.
  memo-for-cols: 1,

  // IN TURN: each addressee responds beside its own address, so the rest of
  // that line is a text box for its initials, date and Concur, Nonconcur or
  // Comments attached. The box claims a cap-height, as the date slot does, so
  // the lines keep the stride of the addresses they stand beside.
  in-turn: in_turn,
  in-turn-responses: in_turn_responses,
  in-turn-response-field: (index, width) => context box(
    width: width,
    height: measure[0].height,
    place(horizon + left, qm.form-field(
      "In_Turn_" + str(index + 1),
      type: "text",
      width: width,
      height: body_font_size,
      field: addressing.at("$path") + "memo_for",
      font: "times",
      size: body_font_size,
      align: "left",
    )),
  ),
)

// The body's region needs no recovery step here: the package's render-body
// rebuilds paragraphs through a state buffer (AFH 33-337 auto-numbering), but
// the rebuilt glyphs keep their spans, which is what the backend reads regions
// from.
#mainmatter[
  #qm.data.at("$body")
]

// The memo's own signature block is the first signer and each additional one
// follows it, junior first. The first keeps the widget name "Signature" a
// single-signer memo has always had; each further one is numbered by its place.
#let signers = (
  (
    lines: lines(addressing.signature_block),
    closing-line: addressing.authority_line,
    path: addressing.at("$path"),
  ),
  ..additional.additional_signers.enumerate().map(((i, signer)) => (
    lines: lines(signer.signature_block),
    closing-line: signer.authority_line,
    path: signer.at("$path", default: additional.at("$path") + "additional_signers." + str(i) + "."),
  )),
).enumerate().map(((i, signer)) => (
  lines: signer.lines,
  closing-line: signer.closing-line,
  // The widget sits at the bottom of AFH 33-337's four blank lines and is
  // sized to two and a half of them, so the line and a half above it stays
  // clear of the body text without moving the block off the fifth line.
  signing-field: qm.signature-field(
    if i == 0 { "Signature" } else { "Signature_" + str(i + 1) },
    field: signer.path + "signature_block",
    height: body_font_size * 2.5,
    tooltip: if i == 0 { "Signature" } else { "Signature of signer " + str(i + 1) },
  ),
))

#backmatter(
  signers: signers,

  ..if cc.len() > 0 { (cc: cc) },

  ..if distribution.len() > 0 { (distribution: distribution) },

  ..if additional.attachments.len() > 0 { (attachments: additional.attachments) },
)

// The action line's wording follows the indorsement's place in the chain
// unless the card's `role` says otherwise: the last indorsement is the approval
// authority and reads Approve / Disapprove, every one before it is a
// coordinating official and reads Concur / Nonconcur. A chain still being
// routed has a coordinator as its last card so far, which `role` marks. Only
// this loop can see whether an indorsement is the last one, so the position is
// resolved here and passed down. Cards of
// other kinds may interleave, so the last indorsement is the last card *of
// this kind*, not the last card. `-1` never matches a real index, which is the
// wanted result when there are no indorsements at all.
// Parenthesized so the method chain can span lines: in markup, a `#let` whose
// expression ends at a line break stops there, and the next line's leading
// `.at(…)` would be read as text.
#let last_indorsement_index = (
  qm.data
    .at("$cards")
    .enumerate()
    .filter(entry => entry.at(1).at("$kind", default: none) == "indorsement")
    .map(entry => entry.at(0))
    .at(-1, default: -1)
)

#for (i, card) in qm.data.at("$cards").enumerate() {
  if card.at("$kind", default: none) == "indorsement" {
    // The quillmark helper leaves an unset/whitespace-only markdown body as
    // the empty string `""`; only non-empty bodies are eval'd into content.
    // Pass truly empty content (`[]`) in the empty case so indorsement can
    // collapse the body's surrounding spacing.
    let body = card.at("$body", default: "")
    let body_content = if type(body) == str { [] } else { body }
    // Per AFH 33-337 Ch. 14, an indorsement is dated when the endorser signs
    // it (distinct from the originating memo's date). The signing date is
    // generally unknown at compile time, so a blank or omitted date leaves the
    // date slot fillable rather than stamping the compile date into it.
    // `qm.ink` reads the card's own address, so a per-card call yields a per-card region
    // even though every iteration shares one `card` loop variable, and it
    // returns `none` for a blank date — the fill-in case below.
    let role = card.additional.role
    let resolved_date = qm.ink(
      card.addressing,
      "date",
      date-pattern(memo-style: memo_style),
    )
    // The card's `$path` prefix composes its canonical schema addresses
    // (`$cards.indorsement.<n>.…`, per-kind ordinal) — the absolute loop
    // index `i` is NOT that ordinal once kinds interleave, so it stays a
    // widget-name suffix only. The card body's region rides its own glyph
    // spans through the package rebuild, per-card because each card's body
    // has its own backend-generated eval site.
    indorsement(
      from: card.addressing.at("from", default: ""),
      to: card.addressing.at("for", default: ""),
      authority-line: card.addressing.authority_line,
      signature-block: lines(card.addressing.signature_block),
      signing-field: qm.signature-field(
        "Ind_" + str(i) + "_Signature",
        field: card.addressing.at("$path") + "signature_block",
        height: body_font_size * 2.5,
        tooltip: "Indorsement signature",
      ),
      ..if card.additional.format != "" { (format: card.additional.format) },
      // An omitted date becomes a fill-in slot for the signing date. Built only
      // when there is no date to print: a widget over a printed date would offer
      // an edit that the rendered document does not carry back.
      date: if resolved_date != none {
        resolved_date
      } else {
        date_slot("Ind_" + str(i) + "_Date", card.addressing.at("$path") + "date")
      },
      ..if card.additional.action != "" { (action: card.additional.action) },
      approval-authority: if role == "approving" {
        true
      } else if role == "coordinating" {
        false
      } else {
        i == last_indorsement_index
      },
      ..if card.additional.attachments.len() > 0 { (attachments: card.additional.attachments) },
      ..if lines(card.additional.cc).len() > 0 { (cc: lines(card.additional.cc)) },
      body_content,
    )
  }
}
