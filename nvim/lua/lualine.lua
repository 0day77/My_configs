require('lualine').setup {
  options = {
    icons_enabled = true,
    component_separators = '|',
    section_separators = '',
  },
  sections = {
    lualine_x = {
      {
        function() return require("noice").api.statusline.mode.get() end,
        cond = function() return require("noice").api.statusline.mode.has() end,
        color = { fg = "#ff9e64" },
      }
    },
    lualine_a = {
      { 'buffers' }
    }
  }
}
