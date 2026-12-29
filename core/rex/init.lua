rex.bind("cmd+e>r", "client.config.reload")

rex.bind("cmd+e>v", "pane.split", { direction = "right" })
rex.bind("cmd+e>s", "pane.split", { direction = "down" })
rex.bind("cmd+e>c", "client.tab.new")

rex.bind("cmd+e>,", "client.tab.previous")
rex.bind("cmd+e>.", "client.tab.next")
rex.bind("cmd+e>h", "pane.copy_mode.enter")

rex.bind("cmd+e>i", "pane.insert_path")
rex.bind("cmd+e>t", "client.quick_terminal.toggle")

rex.bind("cmd+e>f", "pane.new_floating")

local skip = {
  e = true, -- leader
  -- c = true, -- copy
  v = true, -- paste
  -- q = true, -- quit
  --
  h = true,
  j = true,
  k = true,
  l = true,
}

for key in ("abcdefghijklmnopqrstuvwxyz"):gmatch(".") do
  if not skip[key] then rex.bind("cmd+" .. key, "pane.send_key", { key = "ctrl+" .. key }) end
end

-- Smart splits nvim

local function is_vim(ctx)
  local proc = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
  local fg = proc and proc.foreground
  if not fg then return false end
  -- `name` is not always the executable's name, so check `argv0` too
  for _, s in ipairs({ fg.name or "", (fg.argv0 or ""):match("[^/]*$") }) do
    if s:match("^n?vim") then return true end
  end
  return false
end

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("cmd+" .. key, function(ctx)
    if is_vim(ctx) then return false end
    rex.session.focus_direction({ direction = direction })
    return true
  end)
end
