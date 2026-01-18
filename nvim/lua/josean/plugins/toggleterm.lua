return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = 20,
      open_mapping = [[<C-t>]],
      direction = "horizontal", -- أو "vertical" أو "float"
      shade_filetypes = {},
      hide_numbers = true,
      persist_size = true,
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = "curved",
        winblend = 0,
        highlights = {
          border = "Normal",
          background = "Normal",
        },
      },
    })

    -- تعيينات إضافية
    local keymap = vim.keymap
    keymap.set("t", "<C-t>", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
  end,
}
