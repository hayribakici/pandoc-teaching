-- Maintained by hayribakici
-- See LICENSE in the project root for the full license text.

local stringify = pandoc.utils.stringify

local function fail(message)
  error('Flashcards: ' .. message, 0)
end

-- Escape characters that have a special meaning in LaTeX code snippets.
local function escape_tex(text)
  local map = {
    ['\\'] = '\\textbackslash{}',
    ['{'] = '\\{',
    ['}'] = '\\}',
    ['$'] = '\\$',
    ['&'] = '\\&',
    ['#'] = '\\#',
    ['%'] = '\\%',
    ['_'] = '\\_',
    ['~'] = '\\textasciitilde{}',
    ['^'] = '\\textasciicircum{}',
    [' '] = '\\ ',
  }

  return (text:gsub('[\\{}$&#%%_~^ ]', map))
end

-- Let Pandoc convert the contents of one face, keeping lists and mathematics.
local function render(blocks)
  local doc = pandoc.Pandoc(blocks):walk({
    CodeBlock = function(el)
      -- Verbatim cannot be nested in the arguments of \IndexCard.
      local lines = {}

      for line in (el.text .. '\n'):gmatch('(.-)\n') do
        line = line:gsub('\t', '    ')
        lines[#lines + 1] = '\\noindent\\mbox{\\strut '
          .. escape_tex(line)
          .. '}\\par'
      end

      return pandoc.RawBlock(
        'latex',
        '\\begingroup\\ttfamily\\small\n'
          .. table.concat(lines, '\n')
          .. '\n\\endgroup'
      )
    end,

    Table = function()
      fail('Tables are not supported; please use a list.')
    end,

    Image = function()
      fail('Images are not supported by this compact template.')
    end,

    Note = function()
      fail('Please put footnotes directly in the hint text.')
    end,

    RawBlock = function()
      fail('Raw HTML/LaTeX input is not supported.')
    end,

    RawInline = function()
      fail('Raw HTML/LaTeX input is not supported.')
    end,

    Header = function(el)
      return pandoc.Para({ pandoc.Strong(el.content) })
    end,
  })

  return pandoc.write(doc, 'latex', { wrap_text = 'none' })
end

-- Pandoc calls this function with the complete parsed Markdown document.
function Pandoc(doc)
  if not FORMAT:match('latex') then
    fail('Please export as LaTeX or use a LaTeX PDF engine.')
  end

  -- 1. Read nrcards and pass the calculated grid dimensions to the template.
  local count = tonumber(stringify(doc.meta['nrcards'] or '6'))

  if not count or count % 1 ~= 0 or count < 1 or count > 10 then
    fail('nrcards must be an integer from 1 to 10.')
  end

  local layouts = {
    { 1, 1 }, -- 1 card:  1 column,  1 row
    { 1, 2 }, -- 2 cards: 1 column,  2 rows
    { 1, 3 }, -- 3 cards: 1 column,  3 rows
    { 2, 2 }, -- 4 cards: 2 columns, 2 rows
    { 2, 3 }, -- 5 cards: 2 columns, 3 rows, one empty position
    { 2, 3 }, -- 6 cards: 2 columns, 3 rows
    { 2, 4 }, -- 7 cards: 2 columns, 4 rows, one empty position
    { 2, 4 }, -- 8 cards: 2 columns, 4 rows
    { 3, 3 }, -- 9 cards: 3 columns, 3 rows
    { 2, 5 }, -- 10 cards: 2 columns, 5 rows
  }

  local cols, rows = table.unpack(layouts[count])
  local width, height = 180 / cols, 240 / rows

  local function meta(key, value)
    doc.meta[key] = pandoc.MetaString(tostring(value))
  end

  meta('card-width', width)
  meta('card-height', height)
  meta('card-inner-width', width - 12)
  meta('card-inner-height', height - 10)
  meta('card-columns', cols)
  meta('card-rows', rows)
  meta('grid-x-lines', cols + 1)
  meta('grid-y-lines', rows + 1)

  local side = stringify(doc.meta['hint-side'] or 'front')

  if side ~= 'front' and side ~= 'back' then
    fail('hint-side must be front or back.')
  end

  -- 2. Each H1 starts a card. Subsequent blocks belong to its selected face.
  local cards, card, current = {}, nil, side

  for _, block in ipairs(doc.blocks) do
    if block.t == 'Header' and block.level == 1 then
      if stringify(block.content) == '' then
        fail('A card title is empty.')
      end

      card = { title = block.content, front = {}, back = {} }
      cards[#cards + 1] = card
      current = side
    elseif not card then
      fail('The first content must be a heading starting with #.')
    elseif
      block.t == 'Header'
      and block.level == 2
      and (
        stringify(block.content) == 'Front'
        or stringify(block.content) == 'Back'
      )
    then
      current = stringify(block.content) == 'Front' and 'front' or 'back'
    else
      table.insert(card[current], block)
    end
  end

  if #cards == 0 then
    fail('No cards found.')
  end

  -- 3. Emit a front/back pair for every card, repeating its title on both faces.
  local result = {}

  for i, c in ipairs(cards) do
    local title = render({ pandoc.Plain(c.title) }):gsub('%s+$', '')
    local front, back = render(c.front), render(c.back)

    result[#result + 1] = pandoc.RawBlock(
      'latex',
      string.format(
        '\\IndexCard{\\CardFace{%s}{%02d}{%s}}[{\\CardFace{%s}{%02d}{%s}}]',
        title, i, front, title, i, back
      )
    )

    -- 4. Pad full sheets for 5/7; elzcards preserves the matching empty backs.
    if i % count == 0 and i < #cards then
      for _ = 1, cols * rows - count do
        result[#result + 1] = pandoc.RawBlock('latex', '\\IndexCard{}[{}]')
      end
    end
  end

  return pandoc.Pandoc(result, doc.meta)
end
