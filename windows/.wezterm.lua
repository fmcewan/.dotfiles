local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

config.default_domain = 'WSL:Ubuntu'

config.keys = {
  -- new tab: Ubuntu
  { key = 'u', mods = 'CTRL|ALT',
    action = act.SpawnCommandInNewTab { domain = { DomainName = 'WSL:Ubuntu' } } },
  -- new tab: Windows PowerShell
  { key = 'w', mods = 'CTRL|ALT',
    action = act.SpawnCommandInNewTab { domain = { DomainName = 'local' }, args = { 'powershell.exe' } } },
  -- pick any shell or domain from a menu
  { key = 'l', mods = 'CTRL|ALT', action = act.ShowLauncher },
}

local ok, colors = pcall(dofile, wezterm.home_dir .. '/.wezterm-colors.lua')
if ok then config.colors = colors end

config.font = wezterm.font_with_fallback({ 'JetBrainsMono Nerd Font', 'JetBrainsMono NF', 'JetBrainsMono NFP' })
config.font_size = 12.5

config.window_decorations = 'RESIZE'

return config

