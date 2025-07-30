local M = {}

M.apply = function()
  local lspconfig_util_path = vim.fn.stdpath("data") .. "/site/pack/packer/start/nvim-lspconfig/lua/lspconfig/util.lua"
  local lspconfig_plugin_path = vim.fn.stdpath("data") .. "/site/pack/packer/start/nvim-lspconfig/plugin/lspconfig.lua"
  
  local patched = false
  
  -- Patch util.lua if it exists
  if vim.fn.filereadable(lspconfig_util_path) == 1 then
    local lines = vim.fn.readfile(lspconfig_util_path)
    
    -- Look for the problematic line and patch it
    for i, line in ipairs(lines) do
      if line:match("local uv = vim%.uv or vim%.loop") then
        lines[i] = "local uv = vim.loop or vim.uv or {}"
        patched = true
      end
    end
    
    if patched then
      vim.fn.writefile(lines, lspconfig_util_path)
      vim.notify("Successfully patched LSP config util.lua", vim.log.levels.INFO)
    end
  end
  
  -- Patch plugin/lspconfig.lua for vim.version.ge compatibility
  if vim.fn.filereadable(lspconfig_plugin_path) == 1 then
    local lines = vim.fn.readfile(lspconfig_plugin_path)
    local plugin_patched = false
    
    for i, line in ipairs(lines) do
      if line:match("if vim%.version%.ge%(vim%.version%(%)") then
        -- Replace vim.version.ge with a compatibility check
        lines[i] = "if vim.fn.has('nvim-0.11.2') == 1 then"
        plugin_patched = true
        patched = true
      end
    end
    
    if plugin_patched then
      vim.fn.writefile(lines, lspconfig_plugin_path)
      vim.notify("Successfully patched LSP config plugin.lua for version compatibility", vim.log.levels.INFO)
    end
  end
  
  if patched then
    -- Force reload the module
    package.loaded["lspconfig"] = nil
    package.loaded["lspconfig.util"] = nil
    
    return true
  else
    -- Only show message if debugging is enabled
    if vim.env.NVIM_DEBUG_PATCHES then
      vim.notify("No changes needed or pattern not found in LSP config util.lua", vim.log.levels.INFO)
    end
    return false
  end
end

return M
