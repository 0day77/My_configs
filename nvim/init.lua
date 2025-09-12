-- === تثبيت lazy.nvim إذا لم يكن موجودًا ===
local lazypath = vim.fn.stdpath("data") .. "/site/pack/lazy/start/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- === تهيئة الأساس قبل أي شيء ===
require('options')
require('keymaps')

-- === تحميل الإضافات عبر lazy.nvim ===
require("lazy").setup(require("plugins"))

-- === تهيئة متقدمة بعد تحميل الإضافات ===
-- تفعيل الثيم بعد تثبيت جميع الإضافات
vim.cmd([[colorscheme catppuccin]])
require('lsp')
require('telescope')
require('treesitter')
require('lualine')
require('obsidian')
require('zenmode')
require('alpha')
require('twilight')
require('bufferline')
