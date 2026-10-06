local export = {}

-- Enable the following language servers
--  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
--
--  Add any additional override configuration in the following tables. They will be passed to
--  the `settings` field of the server config. You must look up that documentation yourself.
--
--  If you want to override the default filetypes that your language server will attach to you can
--  define the property 'filetypes' to the map in question.
local servers = {
  -- clangd = {},
  -- gopls = {},
  jedi_language_server = {},
  -- pylsp = {},
  -- pyright = {},
  -- rust_analyzer = {},
  -- tsserver = {},
  html = { filetypes = { 'html', 'twig', 'hbs'} },

  lua_ls = {
    Lua = {
      workspace = { checkThirdParty = false },
      telemetry = { enable = false },
    },
  },
}

-- Setup neovim lua configuration
require('neodev').setup()

-- nvim-cmp supports additional completion capabilities, so broadcast that to servers
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

export.setup = function (on_attach)
  -- Apply capabilities and on_attach to every server through the '*' default
  -- config. mason-lspconfig `automatic_enable` enables each installed server
  -- with `vim.lsp.enable`, so these defaults must be set before setup runs.
  vim.lsp.config('*', {
    capabilities = capabilities,
    on_attach = on_attach,
  })

  -- Per-server overrides (settings, filetypes).
  for server_name, settings in pairs(servers) do
    vim.lsp.config(server_name, {
      settings = settings,
      filetypes = (settings or {}).filetypes,
    })
  end

  -- Install the listed servers and auto-enable every installed server
  -- (including ones installed interactively through :Mason, e.g. terraformls,
  -- ts_ls, biome).
  require('mason-lspconfig').setup {
    ensure_installed = vim.tbl_keys(servers),
    automatic_enable = true,
  }
end


return export
