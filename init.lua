-- Load compatibility layer first thing
require("ps.core.compatibility").setup()

-- Setup plugin repair command
require("ps.core.repair_plugins").create_fix_command()

-- Apply patches for v0.11.1 compatibility
pcall(function()
  require("ps.patches.lspconfig_patch").apply()
  require("ps.patches.indent_blankline_patch").apply()
end)

-- Then load plugins setup to ensure we have all plugins
require("ps.plugins-setup")

-- Check if all required plugins are installed
local startup_check = require("ps.core.startup_check")
local plugins_ok = startup_check.check_plugins()

if not plugins_ok then
  vim.notify("Some required plugins are missing. Run :PackerSync to install them.", vim.log.levels.WARN)
end

-- Continue with other modules
require("ps.core.options")
require("ps.core.keymaps")
require("ps.core.colorscheme")

-- Safely require other plugins
local plugins_to_load = {
  "ps.plugins.comment",
  "ps.plugins.nvim-web-devicons",
  "ps.plugins.nvim-tree",
  "ps.plugins.lualine",
  "ps.plugins.telescope",
  "ps.plugins.nvim-cmp",
  "ps.plugins.lsp.mason",
  "ps.plugins.lsp.lspsaga",
  "ps.plugins.lsp.lspconfig",
  "ps.plugins.lsp.null-ls",
  "ps.plugins.autopairs",
  "ps.plugins.treesitter",
  "ps.plugins.gitsigns",
  "ps.plugins.hop",
  "ps.plugins.flash",
  "ps.plugins.indent-blankline",
  "ps.plugins.illuminate",
  "ps.plugins.lazygit",
  "ps.plugins.symbols-outline",
  "ps.plugins.trouble",
  "ps.plugins.bufferline",
  "ps.plugins.avante",
  "ps.plugins.copilot"
}

for _, plugin in ipairs(plugins_to_load) do
  pcall(require, plugin)
end
