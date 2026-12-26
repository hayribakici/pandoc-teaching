#import "default.typst": *

#let callout(kind, title: auto, body) = block(
  width: 100%,
  stroke: 0.5pt + black,
  inset: 4mm,
  body,
)
