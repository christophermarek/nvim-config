local ok, snacks = pcall(require, "snacks")
if not ok then
  vim.notify("snacks.nvim not installed yet -- run :PackerSync", vim.log.levels.WARN)
  return
end

-- snacks.nvim ships as a claudecode dependency; enabling these modules is "free".
-- Full module list: https://github.com/folke/snacks.nvim
snacks.setup({
  bigfile = { enabled = true },   -- auto-disable heavy features on huge files
  quickfile = { enabled = true }, -- render files faster on startup
  notifier = { enabled = true },  -- prettier vim.notify popups
  indent = { enabled = true },    -- indent guides
  input = { enabled = true },     -- nicer vim.ui.input prompts
  picker = { ui_select = true },  -- vim.ui.select becomes a fuzzy picker (chat search)
})
