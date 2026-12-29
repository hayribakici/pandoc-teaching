#import "/Users/hbi/Workspace/pandoc-teaching/worksheets/templates/default.typst": *
#let styles = (
  office: office-style,
  modern: modern-style,
  playful: playful-style,
  minimal: minimal-style,
  learning: learning-style,
)

#let resolve-style(name) = {
  let selected = if name == "" { "office" } else { name }

  assert(
    selected in styles.keys(),
    message: "Expected style: " + repr(styles.keys()),
  )

  styles.at(selected)
}

#show: worksheet.with(
  style: resolve-style("office"),
  title: [Typography Specimen],
  worksheet-number: [99],
  lang: "en",
)

#exercise-heading([Typography Specimen])
This document is a controlled test page for the worksheet typography. It
is intentionally broad: the same style must handle explanations,
instructions, formulas, lists, tables, callouts, and writing space
without manual adjustment.

= Main document heading
<main-document-heading>
This heading is separate from the worksheet exercise heading above. It
tests the normal document hierarchy used inside a worksheet.

== Body text and hierarchy
<body-text-and-hierarchy>
The body text should feel calm and readable. A student should be able to
follow a paragraph without the spacing becoming either cramped or
theatrical. Emphasis should support meaning rather than compete with the
surrounding sentence.

This paragraph contains #strong[bold text], #emph[italic text], and a
short mathematical expression $f\(x\)= 2 x + 1$. The line should remain
visually stable when ordinary text, emphasized text, and mathematics
appear together.

=== A smaller section heading
<a-smaller-section-heading>
Headings should separate ideas clearly while remaining part of the same
worksheet. The spacing before and after each heading is part of the
hierarchy, not an independent decoration.

==== A detailed instruction
<a-detailed-instruction>
Read the paragraph once for meaning. Then identify the important
quantities, write down the relevant formula, and explain which step
should come first. The instruction should remain easy to scan even when
it contains several complete sentences.

===== A fine-grained subheading
<a-fine-grained-subheading>
The smallest heading level is useful for a short subtask. It should be
visibly subordinate without becoming too small or too faint for
printing.

== Short sub-exercises
<short-sub-exercises>
Small exercises are common in worksheets. Their labels should be easy to
scan, while each task should still have enough room for a short
response.

Calculate the derivative of each function.

#worksheet-columns((50, 50),
[
#strong[a)] $f\(x\)= 2^x$

#answer-lines(1)
],
[
#strong[b)] $g\(x\)= x^3 - 4 x$

#answer-lines(1)
],
)
#worksheet-columns((50, 50),
[
#strong[c)] $h\(t\)= 3 / t^2 + 5 t$

#answer-lines(1)
],
[
#strong[d)] $p\(z\)=\(z - 1\)\(z^2 + 2\)$

#answer-lines(1)
],
)
== Lists and inline mathematics
<lists-and-inline-mathematics>
Use the following sequence to solve the problem:

+ Read the values from the table.
+ Choose a suitable formula and write it down.
+ Substitute the values and simplify the result.
+ Check whether the answer is reasonable.

The same process can be written symbolically:

$ m = frac(y_2 - y_1, x_2 - x_1) $

The formula should have enough space around it to be recognized as a
separate mathematical object, without creating an unnecessary page
break.

== Tables and callouts
<tables-and-callouts>
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,center,right,left,),
    table.header([Quantity], [Symbol], [Value], [Unit],),
    table.hline(),
    [Length], [$l$], [$12$], [cm],
    [Width], [$w$], [$8$], [cm],
    [Area], [$A$], [$96$], [cm²],
  )]
  , kind: table
  )

#callout("note", title: "Note")[
A table should be readable at a glance. Its header, body rows,
alignment, and alternating fill should support the information instead
of becoming the main visual feature.

]
#callout("hint", title: "Hint")[
When a calculation takes several steps, leave enough vertical space for
the student to write the intermediate results rather than only the final
answer.

]
== Two-column comparison
<two-column-comparison>
#worksheet-columns((50, 50),
[
=== Method A
<method-a>
Start with the known value and work forward. This method is usually
quick when the relationship between the quantities is already familiar.

],
[
=== Method B
<method-b>
Start with the target quantity and work backward. This method can make
the structure clearer when several operations are chained together.

],
)
== Writing space
<writing-space>
Explain which method you would choose and why.

#answer-lines(4)
== Final check
<final-check>
Before handing in the worksheet, check the units, signs, and arithmetic.
A clear solution is not only correct; it also gives the reader enough
structure to understand how the result was obtained.
