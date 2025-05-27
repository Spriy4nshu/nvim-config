local M = {}

-- Create compatibility layer for Neovim versions
M.setup = function()
  -- Check if vim.uv exists (Neovim 0.10+)
  if vim.uv then
    -- Create vim.loop if it doesn't exist
    if not vim.loop then
      vim.loop = vim.uv
    end
  -- If vim.uv doesn't exist but vim.loop does (older Neovim)
  elseif vim.loop and not vim.uv then 
    vim.uv = vim.loop
  else
    -- Fallback for cases where neither exists (unlikely)
    vim.notify("Neither vim.uv nor vim.loop available. Creating empty compatibility layers.", vim.log.levels.WARN)
    -- Create dummy objects to prevent nil errors
    vim.loop = {}
    vim.uv = {}
  end

  -- Only apply patches if needed (don't clear package cache unnecessarily)
  M.patch_plugins()
end

-- Function to patch problematic plugin files
M.patch_plugins = function()
  -- Define paths to problematic files
  local lspconfig_util_path = vim.fn.stdpath("data") .. "/site/pack/packer/start/nvim-lspconfig/lua/lspconfig/util.lua"
  local ibl_inlay_hints_path = vim.fn.stdpath("data") .. "/site/pack/packer/start/indent-blankline.nvim/lua/ibl/inlay_hints.lua"
  
  -- Check if the files exist
  local lspconfig_exists = vim.fn.filereadable(lspconfig_util_path) == 1
  local ibl_exists = vim.fn.filereadable(ibl_inlay_hints_path) == 1
  
  if not lspconfig_exists and not ibl_exists then
    return
  end
  
  -- Create helper function to apply patch
  local function apply_patch(file_path, search_pattern, replacement)
    if vim.fn.filereadable(file_path) == 0 then
      return
    end
    
    local content = table.concat(vim.fn.readfile(file_path), "\n")
    if content:find(search_pattern) then
      content = content:gsub(search_pattern, replacement)
      local lines = {}
      for line in content:gmatch("([^\n]*)\n?") do
        table.insert(lines, line)
      end
      vim.fn.writefile(lines, file_path)
      vim.notify("Patched " .. file_path, vim.log.levels.INFO)
    end
  end
  
  -- Patch lspconfig util.lua only if it exists and needs patching
  if lspconfig_exists then
    apply_patch(
      lspconfig_util_path,
      "local uv = vim%.uv or vim%.loop",
      "local uv = vim.loop or vim.uv or {}"
    )
  end
  
  -- Patch indent-blankline inlay_hints.lua only if it exists and needs patching
  if ibl_exists then
    apply_patch(
      ibl_inlay_hints_path,
      "local uv = vim%.uv or vim%.loop",
      "local uv = vim.loop or vim.uv or {}"
    )
  end
end

return M
