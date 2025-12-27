require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls", "eslint", "gopls", "ts_ls", "solidity_ls_nomicfoundation", "intelephense" },
})


local on_attach = function(client, bufnr)
  client.server_capabilities.document_formatting = true
  if client.server_capabilities.document_formatting then
    local au_lsp = vim.api.nvim_create_augroup("eslint_lsp", { clear = true })
    vim.api.nvim_create_autocmd("BufWritePre", {
      pattern = "*",
      callback = function()
        vim.lsp.buf.format(nil)
      end,
      group = au_lsp,
    })
  end
  vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, {})
  vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, {})
  vim.keymap.set('n', 'gr', require('telescope.builtin').lsp_references, {})
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
end

local capabilities = require('cmp_nvim_lsp').default_capabilities()
local snippetCapabilities = vim.lsp.protocol.make_client_capabilities()
snippetCapabilities.textDocument.completion.completionItem.snippetSupport = true
snippetCapabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

vim.lsp.config("ts_ls", {
  on_attach = on_attach,
  capabilities = capabilities
})
vim.lsp.enable("ts_ls")

vim.lsp.config("lua_ls", {
  on_attach = on_attach,
  capabilities = capabilities
})
vim.lsp.enable("lua_ls")

vim.lsp.config("eslint", {
  on_attach = on_attach,
  capabilities = capabilities
})
vim.lsp.enable("eslint")

vim.lsp.config("gopls", {
  on_attach = on_attach,
  capabilities = snippetCapabilities
})
vim.lsp.enable("gopls")

vim.lsp.config("solidity_ls_nomicfoundation", {
  on_attach = on_attach,
  capabilities = capabilities
})
vim.lsp.enable("solidity_ls_nomicfoundation")

vim.lsp.config("intelephense", {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    intelephense = {
      environment = {
        phpVersion = "8.2"
      },
      files = {
        maxSize = 5000000,
      },
      diagnostics = {
        enable = true
      }
    }
  }
})
vim.lsp.enable("intelephense")
