-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

-- Reveal.js stretches direct children of the slide. A layout sizes its own board.
local layouts = { ['board'] = true, ['board-right'] = true, ['board-left'] = true, ['board-bottom'] = true, ['board-full'] = true }

function Pandoc(doc)
  if FORMAT ~= 'revealjs' then return end

  for _, block in ipairs(doc.blocks) do
    if block.t == 'Div' and not block.classes:includes('r-stretch') then
      for _, class in ipairs(block.classes) do
        if layouts[class] then
          block.classes:insert('r-stretch')
          break
        end
      end
    end
  end
  return doc
end
