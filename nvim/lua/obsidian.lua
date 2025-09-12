require("obsidian").setup({
  workspaces = {
    {
      name = "ZazenCodes",
      path = vim.fn.expand("~/Obsidian/ZazenCodes"),
    },
  },
  notes_subdir = "inbox",
  new_notes_location = "notes_subdir",
  disable_frontmatter = true,

  templates = {
    subdir = "templates",
    date_format = "%Y-%m-%d",
    time_format = "%H:%M:%S",
  },

  mappings = {
    ["gf"] = {
      action = function()
        return require("obsidian").util.gf_passthrough()
      end,
      opts = { noremap = false, expr = true, buffer = true },
    },
    ["<leader>ti"] = {
      action = function()
        return require("obsidian").util.toggle_checkbox()
      end,
      opts = { buffer = true },
    },
  },

  completion = {
    nvim_cmp = true,
    min_chars = 2,
  },

  ui = {
    checkboxes = {},
    bullets = {},
  },
})
