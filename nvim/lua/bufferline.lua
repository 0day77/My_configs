require("bufferline").setup{
  options = {
    numbers = "none",
    close_command = "Bdelete!",
    right_mouse_command = "Bdelete!",
    middle_mouse_command = "Bdelete!",
    indicator = {
      style = "icon",
    },
    diagnostics = "nvim_lsp",
    offsets = {
      {
        condition = function(bufnr)
          local name = vim.api.nvim_buf_get_name(bufnr)
          return string.match(name, "neoconf%.lua$") ~= nil
        end,
        text = "Neoconf",
        separator = true,
      },
    },
  },
}
