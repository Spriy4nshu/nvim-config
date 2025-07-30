-- GitHub Copilot Configuration

-- Enable Copilot for most file types (disable only for specific ones)
vim.g.copilot_filetypes = {
  ["*"] = true,
  xml = false,
  markdown = false,
  gitcommit = false,
  gitrebase = false,
  help = false,
  hgcommit = false,
  svn = false,
  cvs = false,
}

-- Enable Copilot on startup
vim.g.copilot_enabled = true

-- Set Copilot to use Tab for accepting suggestions
vim.g.copilot_no_tab_map = true

-- Key mappings for Copilot
local keymap = vim.keymap

-- Accept Copilot suggestion with Ctrl+J
keymap.set("i", "<C-J>", 'copilot#Accept("\\<CR>")', {
  expr = true,
  replace_keycodes = false,
  silent = true,
})

-- Navigate Copilot suggestions
keymap.set("i", "<C-L>", "<Plug>(copilot-accept-word)", { silent = true })
keymap.set("i", "<C-H>", "<Plug>(copilot-dismiss)", { silent = true })
keymap.set("i", "<C-N>", "<Plug>(copilot-next)", { silent = true })
keymap.set("i", "<C-P>", "<Plug>(copilot-previous)", { silent = true })

-- Status check function
local function check_copilot_status()
  if vim.fn.exists(':Copilot') == 2 then
    local status = vim.fn['copilot#Enabled']()
    if status == 0 then
      vim.notify("Copilot is installed but not enabled. Run :Copilot setup to authenticate.", vim.log.levels.WARN)
    end
  else
    vim.notify("Copilot plugin not found.", vim.log.levels.ERROR)
  end
end

-- Auto-check status on startup
vim.defer_fn(check_copilot_status, 1000)
