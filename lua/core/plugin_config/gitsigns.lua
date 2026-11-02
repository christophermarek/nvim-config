local ok, gitsigns = pcall(require, "gitsigns")
if not ok then
  vim.notify("gitsigns.nvim not installed yet -- run :PackerSync", vim.log.levels.WARN)
  return
end

gitsigns.setup({
  on_attach = function(bufnr)
    local gs = require("gitsigns")
    local function map(mode, l, r, desc)
      vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
    end

    -- Navigate hunks
    -- In a diff (e.g. a Claude diff review) ]c / [c keep their diff meaning
    map("n", "]c", function()
      if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
    end, "Next git hunk / diff change")
    map("n", "[c", function()
      if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
    end, "Prev git hunk / diff change")

    -- Actions (<leader>g...)
    map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
    map("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
    map("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
    map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line")
    map("n", "<leader>gd", gs.diffthis, "Diff this file")
  end,
})
