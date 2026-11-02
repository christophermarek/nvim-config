vim.g.vimtex_view_method = 'skim'

vim.g.vimtex_compiler_latexmk = {
  out_dir = 'build',
  callback = 1,
  continuous = 1,
  options = {
    '-pdf',
    '-interaction=nonstopmode',
    '-file-line-error',
    '-synctex=1',
  },
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('UserVimtex', { clear = true }),
  pattern = 'tex',
  callback = function(ev)
    vim.keymap.set('n', '<localleader>v', '<plug>(vimtex-view)', { buffer = ev.buf, desc = 'VimTeX view' })
  end,
})
