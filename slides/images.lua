-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

function Para(para)
  if FORMAT ~= 'revealjs' or #para.content ~= 1 then return end

  local image = para.content[1]
  if image.t ~= 'Image' then return end
  if #image.attributes > 0 or #image.classes > 0 then return end

  image.classes:insert('r-stretch')
  -- Recalculate the layout once a lazy-loaded image has dimensions.
  image.attributes.onload = 'Reveal.layout()'
  return para
end
