local alpha = require('alpha')
local dashboard = require('alpha.themes.dashboard')

dashboard.section.header.val = {
  [[        ___                     ___          _____         ]],
  [[       /  /\      ___          /__/\        /  /::\        ]],
  [[      /  /:/_    /  /\         \  \:\      /  /:/\:\       ]],
  [[     /  /:/ /\  /  /:/          \  \:\    /  /:/  \:\      ]],
  [[    /  /:/ /:/ /__/::\      _____\__\:\  /__/:/ \__\:|     ]],
  [[   /__/:/ /:/  \__\/\:\__  /__/::::::::\ \  \:\ /  /:/     ]],
  [[   \  \:\/:/      \  \:\/\ \  \:\~~\~~\/  \  \:\  /:/      ]],
  [[    \  \::/        \  \::/  \  \:\  ~~~    \  \:\/:/       ]],
  [[     \  \:\        /__/:/    \  \:\         \  \::/        ]],
  [[      \  \:\       \__\/      \  \:\         \__\/         ]],
  [[       \__\/                   \__\/                       ]],
  [[        ___                       ___           ___        ]],
  [[       /  /\                     /  /\         /__/\       ]],
  [[      /  /:/_                   /  /::\       _\_ \:\      ]],
  [[     /  /:/ /\  ___     ___    /  /:/\:\     /__/\ \:\     ]],
  [[    /  /:/ /:/ /__/\   /  /\  /  /:/  \:\   _\_ \:\ \:\    ]],
  [[   /__/:/ /:/  \  \:\ /  /:/ /__/:/ \__\:\ /__/\ \:\ \:\   ]],
  [[   \  \:\/:/    \  \:\  /:/  \  \:\ /  /:/ \  \:\ \:\/:/   ]],
  [[    \  \::/      \  \:\/:/    \  \:\  /:/   \  \:\ \::/    ]],
  [[     \  \:\       \  \::/      \  \:\/:/     \  \:\/:/     ]],
  [[      \  \:\       \__\/        \  \::/       \  \::/      ]],
  [[       \__\/                     \__\/         \__\/       ]],
}

dashboard.section.buttons.val = {
  dashboard.button("e", "  New file", "<cmd>ene <CR>"),
  dashboard.button("o", "󰈞  Recently opened files", ":Telescope oldfiles<CR>"),
  dashboard.button("q", "󰅚  Quit NVIM", ":qa<CR>"),
}

local fortune_cmd = vim.fn.executable('fortune')
if fortune_cmd == 1 then
  local handle = io.popen('fortune')
  local fortune = handle:read("*a")
  handle:close()
  dashboard.section.footer.val = fortune
end

dashboard.config.opts.noautocmd = true

alpha.setup(dashboard.config)
