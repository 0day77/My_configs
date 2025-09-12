-- ~/.config/nvim/lua/keymaps.lua

local map = vim.keymap.set

-- === Telescope ===
map('n', '<leader>fs', ':Telescope find_files<CR>', { noremap = true, silent = true })
map('n', '<leader>fp', ':Telescope git_files<CR>', { noremap = true, silent = true })
map('n', '<leader>fz', ':Telescope live_grep<CR>', { noremap = true, silent = true })
map('n', '<leader>fo', ':Telescope oldfiles<CR>', { noremap = true, silent = true })
map('n', '<leader>fb', ':Telescope buffers<CR>', { noremap = true, silent = true })
map('n', '<leader>fh', ':Telescope help_tags<CR>', { noremap = true, silent = true })

-- === NvimTree ===
map('n', '<leader>e', ':NvimTreeToggle<CR>', { noremap = true, silent = true })

-- === Icon Picker ===
map('n', '<leader>ic', ':IconPickerNormal<CR>', { noremap = true, silent = true })

-- === Twilight ===
map('n', '<leader>il', ':Twilight<CR>', { noremap = true, silent = true })

-- === Zen Mode ===
map('n', '<leader>zm', ':ZenMode<CR>', { noremap = true, silent = true })

-- === Markdown Preview (مصحح) ===
map('n', '<leader>mp', function()
  require('markdown-preview.nvim').toggle()
end, { noremap = true, silent = true })

-- === Comment Toggle ===
map({ 'n', 'v' }, '<leader>/', ':CommentToggle<CR>', { noremap = true, silent = true })

-- === Goto-Preview ===
map('n', '<leader>gd', ':lua require("goto-preview").goto_preview_definition()<CR>', { noremap = true, silent = true })
map('n', '<leader>gt', ':lua require("goto-preview").goto_preview_type_definition()<CR>', { noremap = true, silent = true })
map('n', '<leader>gi', ':lua require("goto-preview").goto_preview_implementation()<CR>', { noremap = true, silent = true })
map('n', '<leader>gp', ':lua require("goto-preview").close_all_win()<CR>', { noremap = true, silent = true })

-- === Diagnostics ===
map('n', '<leader>dp', vim.diagnostic.goto_prev, { noremap = true, silent = true })
map('n', '<leader>dn', vim.diagnostic.goto_next, { noremap = true, silent = true })
map('n', '<leader>dd', vim.diagnostic.open_float, { noremap = true, silent = true })
map('n', '<leader>ds', vim.diagnostic.setloclist, { noremap = true, silent = true })
