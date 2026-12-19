-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

-- Reveal.js sizes each board to the space left below the slide heading.
local layouts = { 'board-right', 'board-left', 'board-bottom', 'board-full' }

function Div(el)
  if FORMAT ~= 'revealjs' or el.classes:includes('r-stretch') then return end

  for _, layout in ipairs(layouts) do
    if el.classes:includes(layout) then
      el.classes:insert('r-stretch')
      return el
    end
  end
end
