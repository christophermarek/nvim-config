vim.g.vimtex_view_method = 'skim'

vim.g.vimtex_compiler_latexmk = {
  out_dir = 'build',
  options = {
    '-pdf',
    '-interaction=nonstopmode',
    '-file-line-error',
    '-synctex=1',
  },
}

vim.keymap.set('n', '<localleader>v', '<plug>(vimtex-view)', { desc = 'VimTeX view' })
