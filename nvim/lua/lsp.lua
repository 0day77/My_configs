local on_attach = function(_, bufnr)
  local nmap = function(keys, func, desc)
    if desc then desc = 'LSP: ' .. desc end
    vim.keymap.set('n', keys, func, { buffer = bufnr, desc = desc })
  end

  nmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
  nmap('gd', vim.lsp.buf.definition, '[G]oto [D]efinition')
  nmap('gr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')
  nmap('gt', vim.lsp.buf.type_definition, '[G]oto [T]ype Definition')
  nmap('K', vim.lsp.buf.hover, 'Hover Documentation')
  nmap('<C-k>', vim.lsp.buf.signature_help, 'Signature Documentation')

  vim.api.nvim_buf_create_user_command(bufnr, 'Format', function(_)
    if vim.lsp.buf.format then vim.lsp.buf.format() end
  end, { desc = 'Format current buffer with LSP' })
end

require('mason').setup()
require('mason-lspconfig').setup {
  ensure_installed = {
    'pyright',
    'tsserver',
    'eslint',
    'bashls',
    'jsonls',
    'html',
    'cssls',
    'graphql',
    'dockerfile_language_server',
  }
}

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

local servers = {
  'pyright',
  'tsserver',
  'eslint',
  'bashls',
  'jsonls',
  'html',
  'cssls',
  'graphql',
  'dockerfile_language_server',
}

local server_settings = {
  pyright = {
    settings = {
      python = {
        analysis = {
          autoImportCompletions = false,
          typeCheckingMode = 'off',
        },
      },
    },
  },
  tsserver = {},
  eslint = {},
  bashls = {},
  jsonls = {},
  html = {},
  cssls = {},
  graphql = {},
  dockerfile_language_server = {},
}

for _, lsp in ipairs(servers) do
  require('lspconfig')[lsp].setup {
    on_attach = on_attach,
    capabilities = capabilities,
    settings = server_settings[lsp],
  }
end

require('fidget').setup()
