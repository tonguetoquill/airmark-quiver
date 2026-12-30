#import "@local/quillmark-helper:0.2.0" as qm
#import "@local/afto244:0.0.1": cells, page-image

#set page(margin: 0pt, header: none, footer: none, numbering: none)
#set text(fill: black)

#let mark-stroke = 2pt + rgb("#ff0000")

#let dig(path) = {
  let cur = qm.data
  for part in path.split(".") {
    if type(cur) != dictionary { return none }
    cur = cur.at(part, default: none)
    if cur == none { return none }
  }
  cur
}

#let min-size = 4pt
#let readable-size = 6pt

// The width of the widest word at 1pt. A block measured at a fixed width never
// reports a word that runs past it. A line also breaks after a hyphen or slash
// that a letter follows.
#let widest-word(value) = {
  let breakable = qm.str(value).replace(regex("([-/])(\\pL)"), m => m.captures.join(" "))
  let words = breakable.split(regex("\\s+")).filter(w => w != "")
  calc.max(0pt, ..words.map(w => measure(text(size: 100pt, w)).width)) / 100
}

// Fit the value into its box. One line is centered; a wrapping cell starts at the top.
#let fit-text(field, body, value, w, h, multiline) = context {
  let avail-w = w - 3pt
  let avail-h = h - 1.5pt
  let max-size = if multiline { calc.min(11pt, h * 0.55) } else { calc.min(h * 0.72, 12pt) }
  // Pasted text carries no-break spaces, which would hold a line past the box.
  let body = if multiline {
    show regex("[\u{a0}\u{202f}]"): [ ]
    body
  } else { body }
  let widest = if multiline { widest-word(value) } else { 0pt }
  let fits(size) = {
    let measured = if multiline {
      measure(block(width: avail-w, text(size: size, body)))
    } else {
      measure(text(size: size, body))
    }
    measured.width <= avail-w and measured.height <= avail-h and widest * (size / 1pt) <= avail-w
  }
  let size = max-size
  while size > min-size and not fits(size) { size = calc.max(min-size, size - 0.5pt) }
  // A word too wide at the smallest size breaks anywhere.
  let body = if widest * (size / 1pt) > avail-w {
    show regex("\\S"): it => it + sym.zws
    body
  } else { body }
  let cut = multiline and measure(block(width: avail-w, text(size: size, body))).height > avail-h
  if cut or (not multiline and not fits(size)) {
    qm.warn(field, "This text does not fit its box even at the smallest size, so the page cuts it off.")
  } else if size < readable-size {
    qm.warn(field, "This text fits its box only at " + str(calc.round(size / 1pt, digits: 1)) + " pt, too small to read on the printed form.")
  }
  let valign = if multiline { top } else { horizon }
  box(
    width: w,
    height: h,
    clip: true,
    inset: (x: 1.5pt, y: 0.5pt),
    align(left + valign, text(size: size, body)),
  )
}

// The symbol is not the character. It is a red stroke across the whole box.
#let draw-mark(kind, w, h) = {
  if kind == "X" {
    place(line(start: (0pt, 0pt), end: (w, h), stroke: mark-stroke))
    place(line(start: (w, 0pt), end: (0pt, h), stroke: mark-stroke))
  } else if kind == "/" {
    place(line(start: (w, 0pt), end: (0pt, h), stroke: mark-stroke))
  } else if kind == "-" {
    place(line(start: (0pt, h / 2), end: (w, h / 2), stroke: mark-stroke))
  }
}

#let draw(page-number) = {
  for cell in cells {
    if cell.page != page-number - 1 { continue }
    let x = cell.x * 1pt
    let y = cell.y * 1pt
    let w = cell.w * 1pt
    let h = cell.h * 1pt
    let value = dig(cell.field)
    if cell.kind == "symbol" {
      // The widget rect sits inside the printed rules. Bleed out to those rules.
      let bleed = 1pt
      place(dx: x - bleed, dy: y - bleed, qm.region(cell.field, box(
        width: w + 2 * bleed,
        height: h + 2 * bleed,
        clip: true,
      )[
        #if type(value) == str and value != "" {
          draw-mark(value, w + 2 * bleed, h + 2 * bleed)
        }
      ]))
    } else {
      let shown = if cell.kind == "date" {
        qm.ink(qm.data, cell.field, "[year]-[month padding:zero]-[day padding:zero]")
      } else {
        qm.ink(qm.data, cell.field)
      }
      if shown != none {
        place(dx: x, dy: y, fit-text(cell.field, shown, value, w, h, cell.multiline))
      }
    }
  }
}

#page(width: 828pt, height: 648pt, margin: 0pt, background: page-image(1))[
  #draw(1)
]
#page(width: 828pt, height: 648pt, margin: 0pt, background: page-image(2))[
  #draw(2)
]
