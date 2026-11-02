-- Pending keys (e.g. "2d", "<Space>a", "\"ay") show in the statusline
-- instead of the far bottom-right corner, where they are easy to miss.
vim.o.showcmdloc = 'statusline'

require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = 'auto',
  },
  sections = {
    lualine_c = {
      {
        'filename',
        path = 1,
      },
    },
    lualine_x = {
      { '%S', color = { gui = 'bold' } },
      'encoding', 'fileformat', 'filetype',
    },
  },
}
