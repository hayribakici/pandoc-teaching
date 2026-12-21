-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

function Div(div)
  if FORMAT ~= 'revealjs' or not div.classes:includes('board') then return end

  local surface = pandoc.Div({}, { class = 'board-surface' })
  -- checking whether the author adds some text next/below/under the surface
  if #div.content > 0 then
    local content = pandoc.Div(div.content, { class = 'board-content' })
    div.content = { content, surface }
  else
    div.content = { surface }
  end

  div.classes:insert('r-stretch')
  return div
end
