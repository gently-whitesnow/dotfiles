-- WezTerm configuration

local wezterm = require 'wezterm'

return {
  -- Font configuration
  font = wezterm.font_with_fallback({
    'JetBrains Mono',
    'Fira Code',
  }),
  font_size = 12.0,

  -- Color scheme
  color_scheme = 'Catppuccin Mocha',

  -- Window configuration
  window_padding = {
    left = 4,
    right = 4,
    top = 4,
    bottom = 4,
  },

  -- Tab bar
  enable_tab_bar = true,
  hide_tab_bar_if_only_one_tab = true,

  -- Cursor
  default_cursor_style = 'BlinkingBlock',
}
