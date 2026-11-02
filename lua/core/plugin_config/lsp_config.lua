require("mason").setup()
-- Checking/installing servers costs ~190ms, so do it after the first redraw.
vim.schedule(function()
  require("mason-lspconfig").setup({
    ensure_installed = { "lua_ls", "eslint", "gopls", "ts_ls", "solidity_ls_nomicfoundation", "intelephense" },
    automatic_enable = false, -- servers are enabled below with our settings
  })
end)


-- Formatting on save is handled by conform.nvim (conform.lua), using each
-- project's own formatter config.
--
-- Keymaps go in LspAttach rather than on_attach: vim.lsp.config would let our
-- on_attach replace nvim-lspconfig's own, which defines commands such as
-- :LspEslintFixAll. Neovim 0.11 already maps K (hover), grn, gra, grr, gri.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspKeys", { clear = true }),
  callback = function(ev)
    local function map(lhs, rhs, desc)
      vim.keymap.set('n', lhs, rhs, { buffer = ev.buf, desc = desc, nowait = true })
    end
    map('<leader>rn', vim.lsp.buf.rename, 'Rename symbol')
    map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
    map('gd', vim.lsp.buf.definition, 'Go to definition')
    map('gi', vim.lsp.buf.implementation, 'Go to implementation')
    map('gr', require('telescope.builtin').lsp_references, 'References')
  end,
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config("ts_ls", {
  capabilities = capabilities
})
vim.lsp.enable("ts_ls")

vim.lsp.config("lua_ls", {
  capabilities = capabilities,
  settings = { Lua = { diagnostics = { globals = { "vim" } } } },
})
vim.lsp.enable("lua_ls")

vim.lsp.config("eslint", {
  capabilities = capabilities
})
vim.lsp.enable("eslint")

vim.lsp.config("gopls", {
  capabilities = capabilities
})
vim.lsp.enable("gopls")

vim.lsp.config("solidity_ls_nomicfoundation", {
  capabilities = capabilities
})
vim.lsp.enable("solidity_ls_nomicfoundation")

vim.lsp.config("intelephense", {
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
