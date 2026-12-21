local needs_alarm = false

local function check_timer(el)
  local timer = el.attributes.timer
  if not timer then return end

  assert(timer:match("^%d+:[0-5]%d$"), "Timer: expected MM:SS, e.g. 05:00")
  if el.classes:includes('alarm') then needs_alarm = true end
end

Header = check_timer
Div = check_timer
Span = check_timer

function Pandoc(doc)
  if not needs_alarm then return end

  local src = PANDOC_STATE.user_data_dir .. '/sunny-steps.mp3'
  local alarm = '<template id="timer-alarm"><audio src="%s"></audio></template>'
  doc.blocks:insert(pandoc.RawBlock('html', alarm:format(src)))
  return doc
end
