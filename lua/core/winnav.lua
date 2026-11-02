-- Move to the window in a direction; at an edge, wrap to the far side.
-- Floating windows (pickers, popups) are skipped by wincmd, so they never trap you.
local opposite = { h = 'l', j = 'k', k = 'j', l = 'h' }

return function(dir)
  return function()
    if vim.fn.mode() == 't' then
      vim.cmd('stopinsert')
    end
    local win = vim.api.nvim_get_current_win()
    vim.cmd('wincmd ' .. dir)
    if vim.api.nvim_get_current_win() == win then
      vim.cmd('999wincmd ' .. opposite[dir])
    end
  end
end
