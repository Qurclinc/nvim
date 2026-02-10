require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }
vim.lsp.enable(servers)

local lspconfig = require("lspconfig")

-- C/C++
lspconfig.clangd.setup {}

-- Python
lspconfig.pyright.setup {}

-- Bash
lspconfig.bashls.setup {}

-- read :h vim.lsp.config for changing options of lsp servers 
