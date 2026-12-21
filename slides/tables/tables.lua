-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

local function parse_weights(input)
  local weights, total = {}, 0.0
  for value in input:gmatch('%S+') do
    local weight = tonumber(value)
    assert(weight and weight > 0, 'Invalid column width: ' .. value)
    table.insert(weights, weight)
    total = total + weight
  end

  assert(total < math.huge, 'Column widths are too large')
  return weights, total
end

function Table(tbl)
  if FORMAT ~= 'revealjs' or not tbl.attributes.widths then return end

  local weights, total = parse_weights(tbl.attributes.widths)
  assert(#weights == #tbl.colspecs, 'Expected one width per column')

  -- Pandoc stores {alignment, width}. For widths="1 3", the widths are 1/4 and 3/4.
  for i, column in ipairs(tbl.colspecs) do
    column[2] = weights[i] / total
  end

  tbl.attributes.widths = nil
  return tbl
end
