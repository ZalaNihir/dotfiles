vim.pack.add {
  'https://github.com/goolord/alpha-nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
}

local alpha = require 'alpha'
local dashboard = require 'alpha.themes.dashboard'

-- 1. Your ASCII art header
-- 1. Tilted "N" Monogram + Your Name & Bio
dashboard.section.header.val = {
  [[               /######\      /######\           ]],
  [[              /#######/     /######/            ]],
  [[             /########\    /######/             ]],
  [[            /#########\   /######/              ]],
  [[           /##########\  /######/               ]],
  [[          /######/\####\/######/                ]],
  [[         /######/  \##########/                 ]],
  [[        /######/    \########/                  ]],
  [[       /######/      \#######/                  ]],
  [[      "######"        "######"                  ]],
  [[                                                ]],
  [[                     Nihir                      ]],
  [[            -----------------------             ]],
  [[                                                ]],
  [[    Full Stack Developer | Debian 13 XFCE       ]],
  [[            -----------------------             ]],
}


-- 2. Quick action buttons below the art
dashboard.section.buttons.val = {
  dashboard.button('f', '  Find file', ':Telescope find_files <CR>'),
  dashboard.button('e', '  New file', ':ene <BAR> startinsert <CR>'),
  dashboard.button('r', '  Recent files', ':Telescope oldfiles <CR>'),
  dashboard.button('g', '  Find text', ':Telescope live_grep <CR>'),
  dashboard.button('c', '  Configuration', ':e $MYVIMRC <CR>'),
  dashboard.button('q', '    Quit Neovim', ':qa<CR>'),
}

-- 3. Footer text
-- dashboard.section.footer.val = 'Developer | Debian 13 XFCE'

alpha.setup(dashboard.opts)

