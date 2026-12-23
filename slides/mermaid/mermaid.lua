-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

local needs_mermaid = false

function CodeBlock(block)
  if not block.classes:includes('mermaid') then return end

  -- The plugin expects diagram text without Pandoc's <pre><code> wrapper.
  needs_mermaid = true
  return pandoc.Div(pandoc.Plain(pandoc.Str(block.text)), block.attr)
end

function Pandoc(doc)
  if not needs_mermaid then return end

  -- Reveal.js loads after the slide content.
  local dir = PANDOC_STATE.user_data_dir
  local assets = [[
<link rel="stylesheet" href="%s/mermaid.css">
<script src="%s/vendor/mermaid.js"></script>
<script>
  document.addEventListener('DOMContentLoaded', () => {
    Reveal.registerPlugin('mermaid', RevealMermaid())
  })
</script>]]
  doc.blocks:insert(pandoc.RawBlock('html', assets:format(dir, dir)))
  return doc
end
