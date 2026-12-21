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

local function typst(code)
  return pandoc.RawBlock("typst", code)
end

-- Wrap the original blocks so Pandoc still renders the contents of each cell.
local function columns(div, layout)
  local weights = column_weights[layout]
  assert(weights, "Unknown column layout: " .. layout)
  assert(#div.content == #weights, layout .. " expects " .. #weights .. " .column divs")

  local center_all = div.classes:includes("center")
  local opening = string.format("#worksheet-columns((%s),", table.concat(weights, ", "))
  local cells = pandoc.Blocks{typst(opening)}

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

local surfaces = {
  grid = true,
  blank = true,
  millimeter = true,
  lined = true,
  ["lined-margin"] = true,
  isometric = true,
  dotted = true,
  staff = true,
  polar = true,
  coordinates = true
}

local function board(element)
  local surface

  for _, class in ipairs(element.classes) do
    if class ~= "board" then
      assert(not surface, "Expected one board surface")
      assert(surfaces[class], "Unknown board " .. class)
      surface = class
    end
  end

  local height = element.attributes.height
  assert(not height or height:match("^[1-9]%d*[cm]m$"),
    "Expected a board height like 4cm or 50mm")

  return typst(string.format('#board("%s", %s)', surface or "blank", height or "auto"))
end

function Div(div)
  if div.classes:includes("board") then
    assert(#div.content == 0, "A worksheet board must be empty")
    return board(div)
  end

  local layout
  for _, class in ipairs(div.classes) do
    if class:match("^columns%-") then
      assert(not layout, "Expected one column layout")
      layout = class
    end
  end
  if layout then return columns(div, layout) end
end

function Para(para)
  local span = para.content[1]
  if #para.content ~= 1 or span.t ~= "Span" or #span.content > 0 then return end
  if span.classes:includes("board") then return board(span) end

  local count = span.attributes.lines
  if not count then return end
  assert(count:match("^[1-9]%d*$"), "Expected a positive number of lines, e.g. []{lines=4}")
  return typst("#answer-lines(" .. count .. ")")
end
