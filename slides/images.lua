-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

-- Reveal can stretch only one direct child per slide.
local function fit_image(blocks, first, last)
  local image, count = nil, 0
  local counter = {Image = function() count = count + 1 end}

  for i = first, last do
    local block = blocks[i]
    local classes = block.classes
    if classes and (classes:includes('r-stretch') or classes:includes('stretch')) then return end

    -- Inline and nested images count, but only a standalone image can stretch.
    block:walk(counter)
    if count > 1 then return end
    if block.t == 'Para' and #block.content == 1 and block.content[1].t == 'Image' then
      image = block.content[1]
    end
  end

  if image and #image.attributes == 0 and #image.classes == 0 then
    image.classes:insert('r-stretch')
    -- A jump to a distant slide can size a lazy image before its dimensions are known.
    image.attributes.onload = 'Reveal.layout()'
  end
end

function Pandoc(doc)
  if FORMAT ~= 'revealjs' then return end

  local level = PANDOC_WRITER_OPTIONS.slide_level or 1
  local first = 1
  for i, block in ipairs(doc.blocks) do
    if block.t == 'HorizontalRule' or (block.t == 'Header' and block.level <= level) then
      fit_image(doc.blocks, first, i - 1)
      first = i
    end
  end
  fit_image(doc.blocks, first, #doc.blocks)
  return doc
end
