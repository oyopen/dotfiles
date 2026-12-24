local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Ghostty の TokyoNight Night
local background = '#1a1b26'
local foreground = '#c0caf5'
config.colors = {
  background = background,
  foreground = foreground,
  cursor_bg = foreground,
  cursor_border = foreground,
  cursor_fg = background,
  selection_bg = '#283457',
  selection_fg = foreground,
  ansi = { '#15161e', '#f7768e', '#9ece6a', '#e0af68', '#7aa2f7', '#bb9af7', '#7dcfff', '#a9b1d6' },
  brights = { '#414868', '#f7768e', '#9ece6a', '#e0af68', '#7aa2f7', '#bb9af7', '#7dcfff', '#c0caf5' },
  tab_bar = {
    active_tab = { bg_color = '#283457', fg_color = foreground },
    inactive_tab = { bg_color = background, fg_color = '#a9b1d6' },
  },
}

config.font = wezterm.font_with_fallback {
  'CodeNewRoman Nerd Font Mono',
  { family = 'Hiragino Sans', weight = 'Medium' },
}
config.font_size = 16
config.line_height = 1.075

config.window_background_opacity = 0.95
config.macos_window_background_blur = 100
config.window_decorations = 'INTEGRATED_BUTTONS|RESIZE|MACOS_FORCE_ENABLE_SHADOW'
config.window_frame = {
  active_titlebar_bg = background,
  inactive_titlebar_bg = background,
}
config.native_macos_fullscreen_mode = true
config.hide_mouse_cursor_when_typing = true

return config
