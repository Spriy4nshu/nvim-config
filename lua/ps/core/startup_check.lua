local M = {}

M.check_plugins = function()
  local required_plugins = {
    ["sonokai"] = "sainnhe/sonokai",
    ["nvim-lspconfig"] = "neovim/nvim-lspconfig",
    ["indent-blankline.nvim"] = "lukas-reineke/indent-blankline.nvim"
  }
  
  local missing_plugins = {}
  
  for plugin_name, repo in pairs(required_plugins) do
    local _, _ = pcall(require, plugin_name)
    local plugin_path = vim.fn.stdpath("data") .. "/site/pack/packer/start/" .. plugin_name
    
    if vim.fn.empty(vim.fn.glob(plugin_path)) > 0 then
      table.insert(missing_plugins, repo)
    end
  end
  
  if #missing_plugins > 0 then
    vim.notify("Missing required plugins. Run :PackerSync to install:\n" .. table.concat(missing_plugins, "\n"), vim.log.levels.WARN)
    return false
  end
  
  return true
end

return M
