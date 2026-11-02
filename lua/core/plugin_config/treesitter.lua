-- Keep :help pages on the legacy syntax highlighter.
local original_treesitter_start = vim.treesitter.start
vim.treesitter.start = function(bufnr, lang, opts)
  local buf = bufnr or vim.api.nvim_get_current_buf()
  if vim.bo[buf].filetype == "help" then
    return
  end
  return original_treesitter_start(bufnr, lang, opts)
end

require 'nvim-treesitter.configs'.setup {
  ensure_installed = { "c", "lua", "rust", "ruby", "vim", "vimdoc", "solidity" },

  sync_install = false,
  auto_install = true,
  highlight = {
    enable = true,
  },
}
