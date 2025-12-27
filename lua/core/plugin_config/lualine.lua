require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = 'gruvbox',
  },
  secitons = {
    lualine_a = {
      {
        'filename',
        path = 1,
      }
    }
  }
}
