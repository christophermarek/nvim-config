local ok, conform = pcall(require, "conform")
if not ok then
  vim.notify("conform.nvim not installed yet -- run :PackerSync", vim.log.levels.WARN)
  return
end

-- Format with the PROJECT's own config, or not at all. Every formatter below
-- only runs when the repo you are in configures it (a .prettierrc, an eslint
-- config, stylua.toml, pint.json, ...), and prefers the project's own copy in
-- node_modules/.bin or vendor/bin. No config = the file is saved untouched,
-- so a repo with no formatter never gets reformatted in someone else's style.
-- Indent width etc. also follow the repo's .editorconfig (built into Neovim).
local js = { "prettier", "eslint_d" }

-- Find the nearest dir with one of `names`, but never above the git repo, so a
-- stray config in $HOME can't apply to every project.
local function project_root(names)
  return function(_, ctx)
    local found = vim.fs.root(ctx.dirname, names)
    if not found then return nil end
    local repo = vim.fs.root(ctx.dirname, ".git")
    if repo and #found < #repo then return nil end
    return found
  end
end

local function has_root_file(names)
  local find = project_root(names)
  return function(self, ctx) return find(self, ctx) ~= nil end
end

-- eslint config can also live in package.json under "eslintConfig"
local function eslint_root(self, ctx)
  local found = project_root({
    "eslint.config.js", "eslint.config.mjs", "eslint.config.cjs",
    "eslint.config.ts", "eslint.config.mts", "eslint.config.cts",
    ".eslintrc", ".eslintrc.js", ".eslintrc.cjs", ".eslintrc.json", ".eslintrc.yml", ".eslintrc.yaml",
  })(self, ctx)
  if found then return found end
  local pkg = project_root({ "package.json" })(self, ctx)
  if pkg then
    local f = io.open(pkg .. "/package.json")
    local data = f and f:read("*a") or ""
    if f then f:close() end
    local ok, json = pcall(vim.json.decode, data)
    if ok and type(json) == "table" and json.eslintConfig then return pkg end
  end
end

conform.setup({
  formatters_by_ft = {
    javascript = js,
    javascriptreact = js,
    typescript = js,
    typescriptreact = js,
    vue = js,
    svelte = js,
    css = { "prettier" },
    scss = { "prettier" },
    html = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
    lua = { "stylua" },
    php = { "pint", "php_cs_fixer", stop_after_first = true },
    -- Go has one official style, so it always formats.
    go = { "goimports", "gofmt", stop_after_first = true }, -- goimports includes gofmt
  },
  formatters = {
    -- prettier's own cwd finds its config files (and "prettier" in package.json)
    prettier = { require_cwd = true },
    eslint_d = { require_cwd = true, cwd = eslint_root },
    stylua = { require_cwd = true, cwd = project_root({ ".stylua.toml", "stylua.toml" }) },
    pint = { condition = has_root_file({ "pint.json" }) },
    php_cs_fixer = {
      condition = has_root_file({ ".php-cs-fixer.php", ".php-cs-fixer.dist.php" }),
    },
  },
  notify_no_formatters = false, -- no project formatter = save untouched, silently
  default_format_opts = {
    lsp_format = "never", -- never let an LSP server impose its own style
  },
  format_on_save = function(bufnr)
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end
    return { timeout_ms = 2000 }
  end,
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function() conform.format({ async = true }) end,
  { desc = "Format file / selection" })
vim.keymap.set("n", "<leader>uf", function()
  vim.g.disable_autoformat = not vim.g.disable_autoformat
  vim.notify("Format on save " .. (vim.g.disable_autoformat and "OFF" or "ON"))
end, { desc = "Toggle format on save" })
vim.keymap.set("n", "<leader>ci", "<cmd>ConformInfo<cr>", { desc = "Which formatter runs here" })
