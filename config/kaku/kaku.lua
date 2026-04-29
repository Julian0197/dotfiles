local wezterm = require 'wezterm'

local function resolve_bundled_config()
  local resource_dir = wezterm.executable_dir:gsub('MacOS/?$', 'Resources')
  local candidates = {
    resource_dir .. '/kaku.lua',
    wezterm.executable_dir .. '/../../assets/macos/Kaku.app/Contents/Resources/kaku.lua',
    '/Applications/Kaku.app/Contents/Resources/kaku.lua',
    (os.getenv('HOME') or '') .. '/Applications/Kaku.app/Contents/Resources/kaku.lua',
  }

  for _, candidate in ipairs(candidates) do
    local f = io.open(candidate, 'r')
    if f then
      f:close()
      return candidate
    end
  end

  return nil
end

local config = {}
local bundled = resolve_bundled_config()

if bundled then
  local ok, loaded = pcall(dofile, bundled)
  if ok and type(loaded) == 'table' then
    config = loaded
  else
    wezterm.log_error('Kaku: failed to load bundled defaults from ' .. bundled)
  end
else
  wezterm.log_error('Kaku: bundled defaults not found')
end

config.color_scheme = 'Kaku Light'
config.tab_bar_at_bottom = true

return config
