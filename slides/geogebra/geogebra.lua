-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

local url = 'https://www.geogebra.org/material/iframe/id/%s/width/%s/height/%s' ..
  '/smb/false/stb/false/stbh/false/ai/false/sri/false/szb/false'
local iframe = '<iframe data-external="1" src="%s" width="%s" height="%s" ' ..
  'title="GeoGebra %s" style="border: 0" allowfullscreen></iframe>'

function Div(el)
  if FORMAT ~= 'revealjs' or not el.classes:includes('geogebra') then return end

  local id = el.identifier
  local width = el.attributes.width or '1200'
  local height = el.attributes.height or '400'
  assert(id:match('^[a-zA-Z0-9]+$'), 'GeoGebra: provide a material ID, e.g. id=rtr26rrs')
  assert(width:match('^[1-9]%d*$'), 'GeoGebra: width must be a positive integer in pixels')
  assert(height:match('^[1-9]%d*$'), 'GeoGebra: height must be a positive integer in pixels')

  local src = url:format(id, width, height)
  local frame = iframe:format(src, width, height, id)
  el.identifier, el.attributes.width, el.attributes.height = '', nil, nil
  el.content:insert(1, pandoc.RawBlock('html', frame))
  return el
end
