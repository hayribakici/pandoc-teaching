local needs_timer = false
local needs_alarm = false

local function check_timer(el)
  local timer = el.attributes.timer
  if not timer then return end

  assert(timer:match("^%d+:[0-5]%d$"), "Timer: expected MM:SS, e.g. 05:00")
  needs_timer = true
  needs_alarm = needs_alarm or el.classes:includes('alarm')
end

Header = check_timer
Div = check_timer
Span = check_timer

function Meta(meta)
  if not needs_timer then return end

  local includes = meta["header-includes"]
  if pandoc.utils.type(includes) ~= "List" then
    includes = pandoc.List{includes}
  end

  local dir = PANDOC_STATE.user_data_dir
  local link = '<link rel="stylesheet" href="' .. dir .. '/timer.css">'
  local script = '<script src="' .. dir .. '/vendor/easytimer.min.js"></script>'
  local timer_js = '<script src="' .. dir .. '/timer.js"></script>'

  includes:insert(pandoc.MetaBlocks{
    pandoc.RawBlock("html", link),
    pandoc.RawBlock("html", script),
    pandoc.RawBlock("html", timer_js)
  })
  if needs_alarm then
    local audio = '<audio src="' .. dir .. '/sunny-steps.mp3"></audio>'
    includes:insert(pandoc.MetaBlocks{
      pandoc.RawBlock("html", '<template id="timer-alarm">' .. audio .. '</template>')
    })
  end
  meta["header-includes"] = includes
  return meta
end
