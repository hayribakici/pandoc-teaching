-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

if FORMAT ~= 'revealjs' then return end

local function set_widths(tbl, weights)
  local specs, total = tbl.colspecs, 0
  local widths = {}
  for value in weights:gmatch('%S+') do
    local n = tonumber(value)
    assert(n and n > 0, 'Invalid column width: ' .. value)
    widths[#widths + 1] = n
    total = total + n
  end

  assert(#widths == #specs, 'Wrong number of column widths')
  for i, n in ipairs(widths) do
    specs[i] = {specs[i][1], n / total}
  end
  tbl.colspecs = specs
end

function Table(tbl)
  local attr = tbl.attributes
  local styles = {attr.style}
  if attr.widths then
    set_widths(tbl, attr.widths)
    styles[#styles + 1] = 'table-layout: fixed'
  end
  if attr.width or attr.widths then
    styles[#styles + 1] = 'width: ' .. (attr.width or '100%')
  end
  if #styles > 0 then attr.style = table.concat(styles, '; ') end
  attr.width, attr.widths = nil, nil
  return tbl
end
