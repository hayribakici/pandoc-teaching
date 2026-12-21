-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

local url = 'https://www.geogebra.org/material/iframe/id/%s/width/%s/height/%s' ..
  '/smb/false/stb/false/stbh/false/ai/false/sri/false/szb/false'
local iframe = '<iframe data-external="1" src="%s" width="%s" height="%s" ' ..
  'title="GeoGebra %s" style="border: 0" allowfullscreen></iframe>'

local function to_dimension(attribute, name)
  local value = math.tointeger(attribute)
  assert(value and value > 0, 'GeoGebra: ' .. name .. ' must be a positive integer in pixels')
  return value
end

function Div(el)
  if FORMAT ~= 'revealjs' or not el.classes:includes('geogebra') then return end

  local id = el.identifier
  assert(id:match('^[a-zA-Z0-9]+$'), 'GeoGebra: provide a material ID, e.g. id=rtr26rrs')

  local width = to_dimension(el.attributes['width'] or 1200, 'width')
  local height = to_dimension(el.attributes['height'] or 400, 'height')
  local src = url:format(id, width, height)
  local frame = iframe:format(src, width, height, id)
  -- remove the already consumed attributes
  el.identifier, el.attributes.width, el.attributes.height = '', nil, nil
  el.content:insert(1, pandoc.RawBlock('html', frame))
  return el
end
