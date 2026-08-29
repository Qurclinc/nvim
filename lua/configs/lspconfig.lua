require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }
vim.lsp.enable(servers)

-- -- C/C++
-- vim.lsp.config.clangd.setup {}
--
-- -- Python
-- vim.lsp.config.pyright.setup {}
--
-- -- Bash
-- vim.lsp.config.bashls.setup {}
--
-- -- read :h vim.lsp.config for changing options of lsp servers 

vim.lsp.enable({ "clangd", "pyright", "bashls" })
