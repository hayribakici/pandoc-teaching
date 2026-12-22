// Maintained by hayribakici
// See LICENSE in the project root for the full license text.

#let translations = (
  en: (sheet: "Worksheet", date: "Date", exercise: "Exercise"),
  de: (sheet: "AB", date: "Datum", exercise: "Aufgabe"),
)

#let ink = rgb("#152e44")
#let accent = rgb("#006d69")
#let muted = rgb("#41606b")
#let footer-rule = rgb("#a4b9bf")
#let exercise-rule = rgb("#6b9d9a")
#let writing-color = rgb("#879da4")

#let default-page-margin = (x: 17mm, top: 34mm, bottom: 25mm)
#let writing-step = 10mm
#let writing-stroke = 0.5pt + writing-color

#let worksheet-header(sheet, title, date-label) = [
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

#let worksheet-footer(sheet, title) = [
  #set text(size: 8.6pt, fill: muted)
  #line(length: 100%, stroke: 0.5pt + footer-rule)
  #grid(
    columns: (1fr, auto), gutter: 3mm,
    if title == [] { sheet } else { [#sheet #h(2mm) · #h(2mm) #title] },
    text(fill: accent, weight: 600, context counter(page).display("1 / 1", both: true)),
  )
]

#let exercise-heading(label, title) = context block(
  width: 100%, above: 17mm, below: 4.5mm, sticky: true,
  inset: (bottom: 3mm), stroke: (bottom: 0.5pt + exercise-rule),
)[
  #text(
    size: 8.8pt, weight: 600, tracking: 0.065em, fill: accent,
  )[#upper(label) #counter(heading).display("1")]
  #h(2mm)
  #text(size: 10.3pt, weight: 500, title)
]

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

// Size the number column for the last line so the code stays aligned.
#let numbered-code(start, body) = {
  show raw.line: it => {
    let number = str(start + it.number - 1)
    let digits = str(start + it.count - 1).len()
    box(width: digits * 0.7em, align(right, text(fill: muted, number)))
    h(1em)
    it.body
  }
  body
}

#let worksheet(
  title: [],
  worksheet-number: [],
  lang: "en",
  region: none,
  margin: default-page-margin,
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
    header: worksheet-header(sheet, title, labels.date),
    header-ascent: 8mm,
    footer: worksheet-footer(sheet, title),
    footer-descent: 6mm,
  )

  show heading.where(level: 1): set heading(numbering: "1")
  show heading.where(level: 1): it => exercise-heading(labels.exercise, it.body)

  doc
}
