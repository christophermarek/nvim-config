local original_treesitter_start = vim.treesitter.start
vim.treesitter.start = function(bufnr, lang, opts)
  local buf = bufnr or vim.api.nvim_get_current_buf()
  if vim.api.nvim_buf_get_option(buf, "filetype") == "help" then
    return
  end
  return original_treesitter_start(bufnr, lang, opts)
end

require 'nvim-treesitter.configs'.setup {
  ensure_installed = { "c", "lua", "rust", "ruby", "vim" },

  sync_install = false,
  auto_install = true,
  highlight = {
    enable = true,
    disable = { "help" },
  },
}

require "nvim-treesitter.parsers".get_parser_configs().Solidity = {
  install_info = {
    url = "https://github.com/JoranHonig/tree-sitter-solidity",
    files = { "src/parser.c" },
    requires_generate_from_grammar = true,
  },
  filetype = 'solidity'
}
