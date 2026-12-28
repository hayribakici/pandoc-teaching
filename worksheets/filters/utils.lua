
local M = {}

function M.typst(format, ...)
  return pandoc.RawBlock("typst", string.format(format, ...))
end

function M.typst_inline(format, ...)
  return pandoc.RawInline("typst", string.format(format, ...))
end

function M.stringify(s)
  return pandoc.utils.stringify(s)
end

function M.typst_string(value)
  local escaped = value
    :gsub("\\", "\\\\")
    :gsub('"', '\\"')
    :gsub("\n", "\\n")
    :gsub("\r", "\\r")
    :gsub("\t", "\\t")

  return '"' .. escaped .. '"'
end

function M.modifier(element, base)
  local classes = element.classes:filter(function(class)
    return class ~= base
  end)

  assert(#classes <= 1,
    "Expected at most one modifier for ." .. base)

  return classes[1]
end

return M
