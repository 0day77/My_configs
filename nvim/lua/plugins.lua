-- ~/.config/nvim/lua/plugins.lua

return {
  -- ======== أساسيات ========
  { 'nvim-lua/plenary.nvim' },
  { 'nvim-tree/nvim-web-devicons' },

  -- ======== واجهة المستخدم ========
  { 'catppuccin/nvim', as = 'catppuccin' },
  { 'goolord/alpha-nvim', config = true },
  { 'nvim-lualine/lualine.nvim', config = true },
  { 'akinsho/bufferline.nvim', dependencies = { 'nvim-tree/nvim-web-devicons' }, config = true },
  { 'folke/zen-mode.nvim', config = true },
  { 'folke/twilight.nvim', opts = {} },
  { 'folke/noice.nvim', dependencies = { 'MunifTanjim/nui.nvim' }, config = true },
  { 'kristijanhusak/vim-dadbod-ui', dependencies = { 'tpope/vim-dadbod' }, cmd = { 'DBUI', 'DBUIToggle' } },

  -- ======== التنقل والبحث ========
  { 'nvim-telescope/telescope.nvim', branch = '0.1.x', dependencies = { 'nvim-lua/plenary.nvim' }, config = true },
  { 'nvim-telescope/telescope-symbols.nvim' },
  { 'nvim-tree/nvim-tree.lua', dependencies = { 'nvim-tree/nvim-web-devicons' }, config = true },
  { 'lewis6991/gitsigns.nvim', config = true },
  { 'romgrk/nvim-treesitter-context', config = true },

  -- ======== التحرير ========
  { 'nvim-treesitter/nvim-treesitter', build = ':TSUpdate', dependencies = { 'nvim-treesitter/nvim-treesitter-textobjects' }, config = true },
  { 'windwp/nvim-autopairs', config = true },
  { 'terrortylor/nvim-comment', dependencies = { 'JoosepAlviste/nvim-ts-context-commentstring' }, config = true },
  { 'iamcco/markdown-preview.nvim', ft = { 'markdown' }, build = function() vim.fn['mkdp#util#install']() end },
  { 'tpope/vim-surround' },
  { 'nvim-treesitter/playground' },
  { 'kawre/leetcode.nvim', dependencies = { 'nvim-telescope/telescope.nvim', 'nvim-lua/plenary.nvim' }, opts = { lang = 'python' } },
  { 'yetone/avante.nvim', event = 'VeryLazy', lazy = false, dependencies = { 'nvim-treesitter/nvim-treesitter', 'stevearc/dressing.nvim', 'MunifTanjim/nui.nvim' }, config = true },
  { 'rmagatti/goto-preview', config = true },
  { 'ziontee113/icon-picker.nvim', config = true },
  { 'epwalsh/obsidian.nvim', version = '*', lazy = true, ft = 'markdown', dependencies = { 'nvim-lua/plenary.nvim' }, config = true },

  -- ======== LSP & Autocomplete ========
  { 'neovim/nvim-lspconfig' },
  { 'williamboman/mason.nvim' },
  { 'williamboman/mason-lspconfig.nvim' },
  { 'j-hui/fidget.nvim' },
  { 'hrsh7th/nvim-cmp', dependencies = { 'hrsh7th/cmp-nvim-lsp', 'L3MON4D3/LuaSnip', 'saadparwaiz1/cmp_luasnip' } },
}
