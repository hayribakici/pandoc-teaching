-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

-- An empty span on its own line reserves space for a handwritten answer.
function Para(para)
  local span = para.content[1]
  if #para.content ~= 1 or span.t ~= "Span" or #span.content > 0 then return end

  local count = span.attributes.lines
  if not count then return end
  assert(count:match("^[1-9]%d*$"), "Expected a positive number of lines, e.g. []{lines=4}")
  return pandoc.RawBlock("typst", "#answer-lines(" .. count .. ")")
end
