
#let worksheet(implementation) = (

  callout: (kind, title: auto, body) =>
    (implementation.callout)(kind, title: title, body),
)
