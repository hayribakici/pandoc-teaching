-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

-- Typst divides the space left after gutters according to these ratios.
local column_weights = {
  ["columns-20"] = {20, 80},
  ["columns-40"] = {40, 60},
  ["columns-50"] = {50, 50},
  ["columns-60"] = {60, 40},
  ["columns-80"] = {80, 20},
  ["columns-3"]  = {1, 1, 1}
}

local function typst(format, ...)
  return pandoc.RawBlock("typst", string.format(format, ...))
end

-- Wrap the original blocks so Pandoc still renders the contents of each cell.
local function columns(div, layout)
  local weights = column_weights[layout]

  assert(weights, "Unknown column layout: " .. layout)
  assert(#div.content == #weights,
    layout .. " expects " .. #weights .. " .column divs")

  local center_all = div.classes:includes("center")
  local widths = table.concat(weights, ", ")

  local blocks = pandoc.Blocks{
    typst("#worksheet-columns((%s),", widths)
  }

  for _, column in ipairs(div.content) do
    assert(column.t == "Div" and column.classes:includes("column"),
      "Expected a .column div")

    local centered = center_all or column.classes:includes("center")

    blocks:insert(typst(centered and "centered-column[" or "["))
    blocks:extend(column.content)
    blocks:insert(typst("],"))
  end

  blocks:insert(typst(")"))
  return blocks
end

-- Typst checks the surface name against its drawing functions.
local function board(element)
  local surfaces = element.classes:filter(function(class)
    return class ~= "board"
  end)
  assert(#surfaces <= 1, "Expected one board surface")

  local height = element.attributes.height
  if height then
    -- Capture the number before cm or mm. A decimal point must be followed by digits.
    local value = height:match("^(%d*%.?%d+)[cm]m$")
    -- Reject leading zeros like 05 while allowing 0.5 and .5.
    assert(value and tonumber(value) > 0 and not value:match("^0%d"),
      "Expected a positive board height like 2.5cm or 50mm")
  end

  return typst("#board(%q, %s)", surfaces[1] or "blank", height or "auto")
end

function Div(div)
  if div.classes:includes("board") then
    assert(#div.content == 0, "A worksheet board must be empty")
    return board(div)
  end

  -- Match the prefix so columns() can report unknown layouts such as .columns-45.
  local layouts = div.classes:filter(function(class)
    return class:match("^columns%-") ~= nil
  end)
  assert(#layouts <= 1, "Expected one column layout")
  if #layouts == 1 then
    return columns(div, layouts[1])
  end
end

function Para(para)
  -- Only replace a standalone empty span, since boards and answer lines are blocks.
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
