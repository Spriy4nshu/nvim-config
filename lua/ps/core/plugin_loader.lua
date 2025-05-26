local M = {}

-- Function to safely load a plugin module
M.safe_require = function(module_name)
  local status_ok, module = pcall(require, module_name)
  if not status_ok then
    vim.notify("Failed to load module: " .. module_name, vim.log.levels.WARN)
    return nil
  end
  return module
end

-- Function to patch a plugin by modifying its source file
M.patch_file = function(file_path, pattern, replacement)
  if vim.fn.filereadable(file_path) ~= 1 then
    vim.notify("File not found: " .. file_path, vim.log.levels.ERROR)
    return false
  end
  
  local content = table.concat(vim.fn.readfile(file_path), "\n")
  
  if not content:find(pattern) then
    vim.notify("Pattern not found in " .. file_path, vim.log.levels.WARN)
    return false
  end
  
  content = content:gsub(pattern, replacement)
  local lines = {}
  for line in content:gmatch("([^\n]*)\n?") do
    table.insert(lines, line)
  end
  
  local success = pcall(vim.fn.writefile, lines, file_path)
  if success then
    vim.notify("Successfully patched " .. file_path, vim.log.levels.INFO)
    return true
  else
    vim.notify("Failed to write to " .. file_path, vim.log.levels.ERROR)
    return false
  end
end

return M
