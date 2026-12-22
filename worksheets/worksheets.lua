-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

local column_weights = {
  ["columns-20"] = {1, 4},
  ["columns-40"] = {2, 3},
  ["columns-50"] = {1, 1},
  ["columns-60"] = {3, 2},
  ["columns-80"] = {4, 1},
  ["columns-3"] = {1, 1, 1}
}

local function typst(format, ...)
  return pandoc.RawBlock("typst", string.format(format, ...))
end

-- Wrap the original blocks so Pandoc still renders the contents of each cell.
local function columns(div, layout)
  local weights = column_weights[layout]
  assert(weights, "Unknown column layout: " .. layout)
  assert(#div.content == #weights, layout .. " expects " .. #weights .. " .column divs")

  local center_all = div.classes:includes("center")
  local widths = table.concat(weights, ", ")
  local cells = pandoc.Blocks{typst("#worksheet-columns((%s),", widths)}

  for _, col in ipairs(div.content) do
    assert(col.t == "Div" and col.classes:includes("column"), "Expected a .column div")
    local centered = center_all or col.classes:includes("center")
    cells:insert(typst(centered and "centered-column[" or "["))
    cells:extend(col.content)
    cells:insert(typst("],"))
  end

  cells:insert(typst(")"))
  return cells
end

-- Typst checks the surface name against its drawing functions.
local function board(element)
  local surfaces = element.classes:filter(function(class)
    return class ~= "board"
  end)
  assert(#surfaces <= 1, "Expected one board surface")

  local height = element.attributes.height
  assert(not height or height:match("^[1-9]%d*[cm]m$"),
    "Expected a board height like 4cm or 50mm")

  return typst("#board(%q, %s)", surfaces[1] or "blank", height or "auto")
end

function Div(div)
  if div.classes:includes("board") then
    assert(#div.content == 0, "A worksheet board must be empty")
    return board(div)
  end

  local layouts = div.classes:filter(function(class)
    return class:match("^columns%-") ~= nil
  end)
  assert(#layouts <= 1, "Expected one column layout")
  if #layouts == 1 then
    return columns(div, layouts[1])
  end
end

function CodeBlock(code)
  -- Pandoc uses the first remaining class as the highlighting language.
  local classes = code.classes:filter(function(class)
    return class ~= "numberLines" and class ~= "number-lines"
  end)
  if #classes == #code.classes then
    return
  end

  local start = math.tointeger(code.attributes.startFrom or 1)
  assert(start and start >= 0, "Expected a non-negative integer for startFrom")
  code.classes = classes
  return {typst("#numbered-code(%d)[", start), code, typst("]")}
end

function Para(para)
  local span = para.content[1]
  if #para.content ~= 1 or span.t ~= "Span" or #span.content > 0 then
    return
  end
  if span.classes:includes("board") then
    return board(span)
  end

  local count = span.attributes.lines
  if count then
    assert(count:match("^[1-9]%d*$"), "Expected a positive number of lines, e.g. []{lines=4}")
    return typst("#answer-lines(%s)", count)
  end
end
