// Maintained by hayribakici
// See LICENSE in the project root for the full license text.

#let translations = (
  en: (
    sheet: "Worksheet", date: "Date", exercise: "Exercise",
    note: "Note", hint: "Hint", rule: "Rule",
  ),
  de: (
    sheet: "AB", date: "Datum", exercise: "Aufgabe",
    note: "Hinweis", hint: "Tipp", rule: "Merksatz",
  ),
)

#let ink = rgb("#152e44")
// Use the slide color names with darker shades for text on paper.
#let accents = (
  blue: rgb("#265e97"), orange: rgb("#a7470e"),
  purple: rgb("#7040a0"), red: rgb("#ac3042"),
  green: rgb("#257148"), brown: rgb("#834927"),
  teal: rgb("#006d69"), yellow: rgb("#866200"),
)
#let default-accent = accents.teal
#let muted = rgb("#41606b")
#let footer-rule = rgb("#a4b9bf")
#let writing-color = rgb("#879da4")

#let default-page-margin = (x: 17mm, top: 34mm, bottom: 25mm)
#let writing-step = 10mm
#let writing-stroke = 0.5pt + writing-color

// Use the same page settings at the start of the sheet and after a break.
#let page-orientation(name) = {
  assert(name in ("portrait", "landscape"), message: "Expected orientation: portrait or landscape")
  (flipped: name == "landscape")
}

#let worksheet-header(sheet, title, date-label, accent) = [
  #set text(size: 10pt, weight: 600, fill: muted)
  #grid(
    columns: (46mm, 1fr, 46mm),
    align: (left + horizon, center + horizon, right + horizon),
    text(fill: accent, sheet),
    text(font: ("Charter", "Libertinus Serif"), size: 11pt, weight: 400, fill: ink, title),
    [#date-label #h(2mm)#box(width: 30mm, stroke: (bottom: 0.5pt + muted))[]],
  )
  #v(2mm)
  #grid(
    columns: (19mm, 1fr),
    line(length: 100%, stroke: 2.6pt + accent),
    line(length: 100%, stroke: 0.6pt + ink),
  )
]

#let worksheet-footer(sheet, title, accent) = [
  #set text(size: 8.6pt, fill: muted)
  #line(length: 100%, stroke: 0.5pt + footer-rule)
  #grid(
    columns: (1fr, auto), gutter: 3mm,
    if title == [] { sheet } else { [#sheet #h(2mm) · #h(2mm) #title] },
    text(fill: accent, weight: 600, context counter(page).display("1 / 1", both: true)),
  )
]

#let exercise-heading(label, title, accent) = context block(
  width: 100%, above: 17mm, below: 4.5mm, sticky: true,
  inset: (bottom: 3mm), stroke: (bottom: 0.5pt + accent.lighten(40%)),
)[
  #text(
    size: 8.8pt, weight: 600, tracking: 0.065em, fill: accent,
  )[#upper(label) #counter(heading).display("1")]
  #h(2mm)
  #text(size: 10.3pt, weight: 500, title)
]

// Label notes and hints in the worksheet language and shade rules.
#let callout(kind, body, accent: default-accent) = context {
  let labels = translations.at(text.lang, default: translations.en)
  block(
    width: 100%,
    inset: (x: 4mm, y: 3mm),
    stroke: (left: 1.5pt + accent),
    fill: if kind == "rule" { accent.lighten(93%) },
  )[
    #text(size: 9pt, weight: 600, fill: accent, upper(labels.at(kind)))
    #v(1mm)
    #body
  ]
}

#let worksheet-columns(weights, ..cells) = grid(
  columns: weights.map(weight => weight * 1fr),
  gutter: 6mm,
  ..cells,
)
#let centered-column = grid.cell.with(align: top + center)

#let answer-lines(count) = block(above: 2mm, grid(
  columns: (1fr,),
  rows: (writing-step,) * count,
  stroke: (bottom: writing-stroke),
))

#let worksheet(
  title: [],
  worksheet-number: [],
  lang: "en",
  region: none,
  margin: default-page-margin,
  accent: default-accent,
  doc,
) = {
  let labels = translations.at(lang, default: translations.en)
  let sheet = [#labels.sheet #worksheet-number]

  set document(title: title)
  set text(
    lang: lang,
    region: region,
    font: ("Avenir Next", "Libertinus Serif"),
    size: 10.6pt, weight: 450, fill: ink,
  )
  set par(leading: 0.48em)
  set page(
    paper: "a4",
    margin: margin,
    header: worksheet-header(sheet, title, labels.date, accent),
    header-ascent: 8mm,
    footer: worksheet-footer(sheet, title, accent),
    footer-descent: 6mm,
  )

  show heading.where(level: 1): set heading(numbering: "1")
  show heading.where(level: 1): it => exercise-heading(labels.exercise, it.body, accent)

  show figure.caption: set text(size: 9pt, fill: muted)
  show figure.where(kind: table): set figure.caption(position: top)
  set table(
    inset: (x: 4mm, y: 2mm),
    stroke: (x: none, y: 0.4pt + accent.lighten(70%)),
    fill: (_, row) => if calc.even(row) { accent.lighten(93%) },
  )
  show table: it => {
    if not it.children.any(child => child.func() == table.header) {
      return it
    }
    show table.cell.where(y: 0): set text(weight: 600, fill: accent)
    it
  }

  doc
}
