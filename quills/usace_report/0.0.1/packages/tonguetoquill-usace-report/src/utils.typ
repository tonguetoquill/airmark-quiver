#let falsey(v) = (
  v == none
    or v == false
    or (type(v) == array and v.len() == 0)
    or (type(v) == str and v.trim() == "")
    or v == []
)

#let trim-inline(v) = {
  if type(v) != content { return v }
  let kids = v.at("children", default: none)
  if kids == none { return v }
  let padding(c) = c == [ ] or c.func() == parbreak or c == linebreak()
  while kids.len() > 0 and padding(kids.first()) { kids = kids.slice(1) }
  while kids.len() > 0 and padding(kids.last()) { kids = kids.slice(0, -1) }
  kids.sum(default: [])
}

#let plain-text(it) = {
  if type(it) == str { return it }
  if type(it) != content { return "" }
  if it.func() in ([ ].func(), linebreak, parbreak) { return " " }
  if it.has("text") { return plain-text(it.text) }
  if it.has("children") { return it.children.map(plain-text).join(default: "") }
  if it.has("body") { return plain-text(it.body) }
  if it.has("child") { return plain-text(it.child) }
  ""
}

#let blank(v) = falsey(v) or plain-text(v).trim() == ""

#let ensure-array(v) = {
  if v == none { () } else if type(v) == array { v } else { (v,) }
}

#let join-inline(value, sep: ", ") = {
  if value == none { return [] }
  let items = ensure-array(value).map(trim-inline).filter(item => not blank(item))
  let joined = items.map(item => [#item]).join(sep)
  if joined == none { [] } else { joined }
}

#let statement-date-pattern = "[day padding:zero] [month repr:short] [year]"
#let table-date-pattern = "[month repr:numerical padding:zero]/[day padding:zero]/[year]"

// A table or block equation sits after its figure, not inside it, so PDF/UA-1
// tags it as itself; the figure carries the caption and the count. The table
// keeps to one page with its caption, as a figure does, unless together they
// outgrow the page's text area.
#let captioned(it, kind: table, supplement: [Table], gap: 0.65em, margin: 1in) = {
  let caption = figure([], kind: kind, supplement: supplement, caption: [], gap: 0pt)
  if kind == table { caption = align(center, pdf.artifact(caption)) }
  block(sticky: true, width: 100%, below: gap, caption)
  if kind == table {
    context {
      let width = page.width - 2 * margin
      let height = measure(width: width, caption).height + gap.to-absolute() + measure(width: width, it).height
      block(above: gap, width: 100%, breakable: height > page.height - 2 * margin, align(center, it))
    }
  } else {
    block(above: gap, it)
  }
}
