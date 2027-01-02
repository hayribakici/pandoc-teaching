
-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

-- Resolve modules relative to this filter.
local directory = pandoc.path.directory(PANDOC_SCRIPT_FILE)

package.path = pandoc.path.join{directory, "?.lua"}
  .. ";" .. package.path

local utils = require("utils")
local callouts = require("callouts")
local boards = require("boards")
local columns = require("columns")

local function Meta(meta)
  if not meta.accent then
    return
  end

  local name = pandoc.utils.stringify(meta.accent):lower()

  assert(
    name:match("^%a+$")
      or name:match("^#%x%x%x$")
      or name:match("^#%x%x%x%x%x%x$"),
    "Expected an accent name, #RGB or #RRGGBB."
  )

  meta.accent = pandoc.MetaInlines{
    pandoc.RawInline("typst", name)
  }

  return meta
end

local function pagebreak(span)
  local orientation = utils.modifier(span, "pagebreak")

  if orientation then
    return utils.typst(
      "#set page(..page-orientation(%s))",
      utils.typst_string(orientation)
    )
  end

  return utils.typst("#pagebreak()")
end

local function answer_lines(span)
  local count = span.attributes.lines

  if not count then
    return
  end

  assert(
    count:match("^[1-9]%d*$"),
    "Expected a positive number of lines, e.g. []{lines=4}"
  )

  local label = span.attributes.label
  if not label and #span.content > 0 then
    label = pandoc.utils.stringify(span.content)
  end

  if label then
    return utils.typst(
      "#answer-lines(%s, body: [%s])",
      count,
      utils.typst_string(label)
    )
  end

  return utils.typst("#answer-lines(%s)", count)
end

local function blank(span)
  local width = span.attributes.width

  if width then
    -- extract digits only for validation
    local value = width:match("^%s*(%d*%.?%d+)")
    assert(
      value and tonumber(value) > 0,
      "Expected a positive numeric blank width like 2cm"
    )
  end

  -- Let Typst apply its default width when no width was provided.
  local arg = width and ("width: " .. width) or ""
  return utils.typst_inline("#blank(%s)", arg)
end

local function Header(header)
  local exercise = header.classes:includes("ex") or header.classes:includes("exercise") 
  if not exercise then return end

  return utils.typst("#exercise-heading([%s])", utils.stringify(header.content))
end

local function Note(note)
  local content = pandoc.write(pandoc.Pandoc(note.content), "typst")
  return utils.typst_inline("#worksheet-sidenote[%s]", content)
end

local function Div(div)
  return columns.Div(div)
    or boards.Div(div)
    or callouts.BlockQuote(div)
end

local function Para(para)
  local span = para.content[1]

  if #para.content ~= 1
      or span.t ~= "Span" then
    return
  end

  if span.classes:includes("board") then
    return boards.Span(span)
  end

  if span.classes:includes("pagebreak") then
    return pagebreak(span)
  end

  return answer_lines(span)
end

local function Span(span)
  if span.classes:includes("blank") then
    return blank(span)
  end
end

return {
  {
    Meta = Meta,
    Header = Header,
    Div = Div,
    BlockQuote = callouts.BlockQuote,
    Para = Para,
    Span = Span,
    Note = Note,
  }
}
