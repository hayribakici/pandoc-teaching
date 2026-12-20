-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

local layouts = {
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
  local surface = nil

  for _, class in ipairs(element.classes) do
    if class ~= "board" then
      assert(surface == nil, "Expected one board surface")
      assert(layouts[class], "Unknown board " .. class)
      surface = class
    end
  end

  surface = surface or "blank"

  local height = element.attributes.height or "4cm"
  assert(height:match("^[1-9]%d*[cm]m$"),
    "Expected a board height like 4cm or 50mm")

  return pandoc.RawBlock("typst",
    string.format('#board("%s", %s)', surface, height))
end

function Div(div)
  if div.classes:includes("board") then
    assert(#div.content == 0, "A worksheet board must be empty")
    return board(div)
  end
end

function Para(para)
  local span = para.content[1]
  if #para.content ~= 1 or span.t ~= "Span" or #span.content > 0 then return end
  if span.classes:includes("board") then return board(span) end

  local count = span.attributes.lines
  if not count then return end
  assert(count:match("^[1-9]%d*$"), "Expected a positive number of lines, e.g. []{lines=4}")
  return pandoc.RawBlock("typst", "#answer-lines(" .. count .. ")")
end
