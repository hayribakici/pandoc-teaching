
#let callout-types = (
  info: rgb("#E6F0FC"),
  todo: rgb("#E6F0FC"),
  example: rgb("#F1EEFD"),

  // Warning
  warning: rgb("#FDF1E5"),
  caution: rgb("#FDF1E5"),
  attention: rgb("#FDF1E5"),

  // Danger
  danger: rgb("#FDEAEC"),
  error: rgb("#FDEAEC"),

  // Failure
  failure: rgb("#FDEAEC"),
  fail: rgb("#FDEAEC"),
  missing: rgb("#FDEAEC"),

  // Question
  question: rgb("#FDF1E5"),
  help: rgb("#FDF1E5"),
  faq: rgb("#FDF1E5"),

  // Tip
  tip: rgb("#E4F8F8"),
  hint: rgb("#E4F8F8"),
  important: rgb("#E4F8F8"),

  // Success
  check: rgb("#E6F7ED"),
  done: rgb("#E6F7ED"),
  success: rgb("#E6F7ED"),

  // Note
  note: rgb("#E6F0FC"),
  plain: rgb("#FFFFFF"),

  // Summary
  abstract: rgb("#E4F8F8"),
  summary: rgb("#E4F8F8"),
  tldr: rgb("#E4F8F8"),

  // Other
  quote: rgb("#F5F5F5"),
  cite: rgb("#F5F5F5"),
  bug: rgb("#FDEAEC"),

  // Educational callouts
  rule: rgb("#E6F0FC"),
  definition: rgb("#E6F0FC"),
  formula: rgb("#F1EEFD"),
  method: rgb("#E4F8F8"),
)

#let callout(kind, title: auto, body) = {
  assert(
    kind in callout-types,
    message: "Unknown callout type: " + kind,
  )

  let fill = callout-types.at(kind)

  if title == auto {
    title = kind.first().upper() + kind.slice(1)
  }

  block(
    width: 100%,
    fill: fill,
    inset: 10pt,
    radius: 4pt,
  )[
    *#title*

    #body
  ]
}
