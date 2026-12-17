vim.pack.add {
  -- Dependencies
  { src = gh 'echasnovski/mini.icons' },
  { src = gh 'nvim-lua/plenary.nvim' },
  { src = gh 'stevearc/dressing.nvim' },

  -- Main plugins
  { src = gh 'goolord/alpha-nvim' },
  { src = gh 'nvim-flutter/flutter-tools.nvim' },
  -- { src = gh 'pmizio/typescript-tools.nvim' },
}

-- [[ alpha-nvim ]]
local alpha = require 'alpha'
local dashboard = require 'alpha.themes.dashboard'

dashboard.section.header.val = {
  '█████████             ████████████████',
  '████████                ██████████████',
  '███████                   ████████████',
  '██████                  ██████████████',
  '██████    ██  █████████  █████████████',
  '█████  █ █████████████████████████████',
  '██████ ████                     ██████',
  '████               █ █                ',
  '██         █      █████               ',
  '           ██     ██  ██              ',
  '          █   ██   ██ ██              ',
  '            █  █████████             █',
  '            ████████████         █████',
  '             ██████████ █    █    ████',
  '              █ ██████   █ ████    ███',
  '              ██ █  █    █ █   █   ███',
  '███████    ██   ██     ███ █   █     █',
  '████████   ██  █ ███   ███ ███ ██     ',
  '█████████  █    █ ███   █  ██████     ',
  '█████████   ██ ███          ██   █    ',
}

dashboard.section.buttons.val = {
  dashboard.button('r', '  > Recent', ':Telescope oldfiles<CR>'),
  dashboard.button('s', ' > Settings', ':e $MYVIMRC<CR>'),
}

alpha.setup(dashboard.opts)

-- [[ flutter-tools.nvim ]]
require('flutter-tools').setup {
  dev_log = {
    focus_on_open = false,
  },
  decorations = {
    statusline = {
      app_version = true,
      device = true,
      project_config = false,
    },
  },
  widget_guides = {
    enabled = true,
  },
}
