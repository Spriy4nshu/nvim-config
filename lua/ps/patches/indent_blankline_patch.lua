local M = {}

M.apply = function()
  local ibl_path = vim.fn.stdpath("data") .. "/site/pack/packer/start/indent-blankline.nvim/lua/ibl/inlay_hints.lua"
  
  if vim.fn.filereadable(ibl_path) ~= 1 then
    vim.notify("indent-blankline inlay_hints.lua not found at: " .. ibl_path, vim.log.levels.WARN)
    return false
  end
  
  local lines = vim.fn.readfile(ibl_path)
  local patched = false
  
  -- Look for the problematic line and patch it
  for i, line in ipairs(lines) do
    if line:match("local uv = vim%.uv or vim%.loop") then
      lines[i] = "local uv = vim.loop or vim.uv or {}"
      patched = true
    end
  end
  
  if patched then
    vim.fn.writefile(lines, ibl_path)
    vim.notify("Successfully patched indent-blankline inlay_hints.lua", vim.log.levels.INFO)
    
    -- Force reload the module
    package.loaded["ibl"] = nil
    package.loaded["ibl.inlay_hints"] = nil
    
    return true
  else
    -- Only show message if debugging is enabled
    if vim.env.NVIM_DEBUG_PATCHES then
      vim.notify("No changes needed or pattern not found in indent-blankline", vim.log.levels.INFO)
    end
    return false
  end
end

return M
