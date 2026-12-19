-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

if FORMAT ~= 'revealjs' then return end

local palette = {
  blue   = '#4385c6',
  orange = '#e98632',
  purple = '#9461c5',
  red    = '#d95358',
  green  = '#3a9c68',
  brown  = '#986245',
  teal   = '#189997',
  yellow = '#e8b326',
}

local function color(value)
  value = pandoc.utils.stringify(value):lower()
  if value:match('^#%x%x%x$') or value:match('^#%x%x%x%x%x%x$') then return value end
  return assert(palette[value], 'Unknown color: ' .. value .. '. Use a preset, #RGB or #RRGGBB.')
end

-- Read the deck accent first. Without one, table colors leave the green checks alone.
traverse = 'topdown'
local table_property = '--table-color'

function Meta(meta)
  if not meta.accent then return end

  table_property = '--accent'
  local css = '<style>:root { --accent: ' .. color(meta.accent) .. '; }</style>'
  local includes = meta['header-includes']
  if pandoc.utils.type(includes) ~= 'List' then
    includes = pandoc.List{includes}
  end
  includes:insert(pandoc.MetaBlocks{pandoc.RawBlock('html', css)})
  meta['header-includes'] = includes
  return meta
end

function Table(tbl)
  local attr = tbl.attributes
  if not attr.color then return end

  local style = table_property .. ': ' .. color(attr.color)
  attr.style = attr.style and (attr.style .. '; ' .. style) or style
  attr.color = nil
  return tbl
end
