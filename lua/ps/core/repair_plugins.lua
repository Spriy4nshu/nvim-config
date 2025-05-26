local M = {}

M.create_fix_command = function()
  vim.cmd([[
    command! FixPlugins lua require('ps.core.repair_plugins').fix_all()
  ]])
end

M.fix_all = function()
  -- Apply LSP config patch
  require('ps.patches.lspconfig_patch').apply()
  
  -- Apply indent-blankline patch
  require('ps.patches.indent_blankline_patch').apply()
  
  -- Reload Neovim config
  vim.cmd('source ' .. vim.fn.stdpath('config') .. '/init.lua')
  
  vim.notify("Applied fixes to plugins. Neovim config reloaded.", vim.log.levels.INFO)
end

return M
