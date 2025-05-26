local M = {}

M.apply = function()
  local lspconfig_util_path = vim.fn.stdpath("data") .. "/site/pack/packer/start/nvim-lspconfig/lua/lspconfig/util.lua"
  
  if vim.fn.filereadable(lspconfig_util_path) ~= 1 then
    vim.notify("LSP config util.lua not found at: " .. lspconfig_util_path, vim.log.levels.WARN)
    return false
  end
  
  local lines = vim.fn.readfile(lspconfig_util_path)
  local patched = false
  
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
    
    -- Force reload the module
    package.loaded["lspconfig"] = nil
    package.loaded["lspconfig.util"] = nil
    
    return true
  else
    vim.notify("No changes needed or pattern not found in LSP config util.lua", vim.log.levels.INFO)
    return false
  end
end

return M
