-- Load compatibility layer first thing
require("ps.core.compatibility").setup()

-- Setup plugin repair commandem
require("ps.core.repair_plugins").create_fix_command()re("ps.core.plugin_loader")

-- Try to apply patches directly
pcall(function()/pack/packer/start/nvim-lspconfig/lua/lspconfig/util.lua"
  require("ps.patches.lspconfig_patch").apply()v = vim%.uv or vim%.loop", "local uv = vim.loop or vim.uv or {}")
  require("ps.patches.indent_blankline_patch").apply()
end)atic indent-blankline file
hints.lua"
-- Then load plugins setup to ensure we have all pluginsin_loader.patch_file(ibl_path, "local uv = vim%.uv or vim%.loop", "local uv = vim.loop or vim.uv or {}")
require("ps.plugins-setup")
nsure we have all plugins
-- Check if all required plugins are installed)
local startup_check = require("ps.core.startup_check")
local plugins_ok = startup_check.check_plugins()ns are installed
("ps.core.startup_check")
if not plugins_ok thencheck_plugins()
  vim.notify("Some required plugins are missing. Run :PackerSync to install them.", vim.log.levels.WARN)
end
are missing. Run :PackerSync to install them.", vim.log.levels.WARN)
-- Continue with other modules
require("ps.core.options")
require("ps.core.keymaps")
require("ps.core.colorscheme")

-- Safely require other plugins
local plugins_to_load = {
  "ps.plugins.comment",
  "ps.plugins.nvim-tree",local plugins_to_load = {require("ps.plugins.indent-blankline")
  "ps.plugins.lualine",  "ps.plugins.comment",require("ps.plugins.illuminate")
  "ps.plugins.telescope",  "ps.plugins.nvim-tree",require("ps.plugins.lazygit")
  "ps.plugins.nvim-cmp",  "ps.plugins.lualine",require("ps.plugins.symbols-outline")
  "ps.plugins.lsp.mason",  "ps.plugins.telescope",require("ps.plugins.trouble")
  "ps.plugins.lsp.lspsaga",  "ps.plugins.nvim-cmp",require("ps.plugins.bufferline")
  "ps.plugins.lsp.lspconfig",  "ps.plugins.lsp.mason",require("ps.plugins.copilot")
  "ps.plugins.lsp.null-ls",  "ps.plugins.lsp.lspsaga",  "ps.plugins.lsp.lspconfig",  "ps.plugins.lsp.null-ls",  "ps.plugins.autopairs",
  "ps.plugins.autopairs",
  "ps.plugins.treesitter",
  "ps.plugins.gitsigns",  "ps.plugins.hop",














end  pcall(require, plugin)for _, plugin in ipairs(plugins_to_load) do}  "ps.plugins.copilot"  "ps.plugins.bufferline",  "ps.plugins.trouble",  "ps.plugins.symbols-outline",  "ps.plugins.lazygit",  "ps.plugins.illuminate",  "ps.plugins.indent-blankline",  "ps.plugins.hop",  "ps.plugins.indent-blankline",
  "ps.plugins.illuminate",
  "ps.plugins.lazygit",
  "ps.plugins.symbols-outline",
  "ps.plugins.trouble",
  "ps.plugins.bufferline",
  "ps.plugins.copilot"
}

for _, plugin in ipairs(plugins_to_load) do
  pcall(require, plugin)
end
