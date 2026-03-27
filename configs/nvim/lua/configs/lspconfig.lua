-- lua/configs/lspconfig.lua
local on_attach = require("nvchad.configs.lspconfig").on_attach
local on_init = require("nvchad.configs.lspconfig").on_init
local capabilities = require("nvchad.configs.lspconfig").capabilities

local defaults = {
  on_attach = on_attach,
  on_init = on_init,
  capabilities = capabilities,
}

-- Servidores con configuración por defecto
local servers = {
  "html", "cssls", "ts_ls", "clangd",
  "gopls", "kotlin_language_server", "rust_analyzer",
}

for _, lsp in ipairs(servers) do
  vim.lsp.config(lsp, defaults)
end

vim.lsp.enable(servers)

-- Configuración específica para Python con Pyright
vim.lsp.config("pyright", vim.tbl_deep_extend("force", defaults, {
  settings = {
    pyright = {
      autoImportCompletions = true,
    },
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        typeCheckingMode = "basic",
        diagnosticMode = "workspace",
        completeFunctionParens = true,
      },
    },
  },
}))

vim.lsp.enable "pyright"
