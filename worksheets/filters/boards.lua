
local utils = require("utils")

local M = {}

function M.render(element)
  local surface = utils.modifier(element, "board") or "blank"
  local height = element.attributes.height

  if height then
    local value = height:match("^(%d*%.?%d+)[cm]m$")

    assert(
      value and tonumber(value) > 0
        and not value:match("^0%d"),
      "Expected a positive board height like 2.5cm or 50mm"
    )
  end

  return utils.typst(
    "#board(%s, %s)",
    utils.typst_string(surface),
    height or "auto"
  )
end

function M.Div(div)
  if not div.classes:includes("board") then
    return
  end

  assert(#div.content == 0,
    "Board divs must be empty")

  return M.render(div)
end

function M.Span(span)
  if span.classes:includes("board")
      and #span.content == 0 then
    return M.render(span)
  end
end

return M

