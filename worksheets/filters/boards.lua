
local utils = require("utils")

local M = {}

function M.board(element)
  local surface = utils.modifier(element, "board") or "blank"
  local height = element.attributes.height

  if height then
    local value = height:match("^%s*(%d*%.?%d+)")

    assert(
      value and tonumber(value) > 0,
      "Expected a positive numeric board height like 4cm"
    )
  end

  local args = height and (", height: " .. height) or ""
  return utils.typst(
    "#board(%s%s)",
    utils.typst_string(surface),
    args
  )
end

function M.Div(div)
  if not div.classes:includes("board") then
    return
  end
  return M.board(div)
end

function M.Span(span)
  if span.classes:includes("board")
      and #span.content == 0 then
    return M.board(span)
  end
end

return M

