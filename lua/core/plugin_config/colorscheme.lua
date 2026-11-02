vim.o.termguicolors = true
vim.o.background = "dark"

-- Modus Vivendi: pure black background, WCAG AAA (7:1) contrast on every
-- foreground colour. Falls back to the old GitHub theme if it is missing.
local ok, modus = pcall(require, "modus-themes")
if not ok then
  vim.cmd("colorscheme github_dark_high_contrast")
  return
end

modus.setup({
  style = "modus_vivendi",
  variants = { modus_vivendi = "default" }, -- or "tinted", "deuteranopia", "tritanopia"
  dim_inactive = true, -- dim the windows you are NOT in, so focus is obvious
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
  },
})
vim.cmd("colorscheme modus_vivendi")
