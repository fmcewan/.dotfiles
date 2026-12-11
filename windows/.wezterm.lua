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

return config
