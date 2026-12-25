
local utils = require("utils")

local M = {}

local column_weights = {
  ["columns-20"] = {20, 80},
  ["columns-40"] = {40, 60},
  ["columns-50"] = {50, 50},
  ["columns-60"] = {60, 40},
  ["columns-80"] = {80, 20},
  ["columns-3"]  = {1, 1, 1}
}

function M.render(div, layout)
  local weights = column_weights[layout]

  assert(weights, "Unknown column layout: " .. layout)

  assert(#div.content == #weights,
    layout .. " expects " .. #weights .. " .column divs")

  local center_all = div.classes:includes("center")
  local widths = table.concat(weights, ", ")

  local blocks = pandoc.Blocks{
    utils.typst("#worksheet-columns((%s),", widths)
  }

  for _, column in ipairs(div.content) do
    assert(
      column.t == "Div"
        and column.classes:includes("column"),
      "Expected a .column div"
    )

    local centered = center_all
      or column.classes:includes("center")

    blocks:insert(
      utils.typst(centered and "centered-column[" or "[")
    )

    blocks:extend(column.content)
    blocks:insert(utils.typst("],"))
  end

  blocks:insert(utils.typst(")"))

  return blocks
end

function M.Div(div)
  local layouts = div.classes:filter(function(class)
    return class:match("^columns%-") ~= nil
  end)

  assert(#layouts <= 1, "Expected one column layout")

  if #layouts == 1 then
    return M.render(div, layouts[1])
  end
end

return M

