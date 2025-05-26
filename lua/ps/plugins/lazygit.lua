-- Check if lazygit.nvim is loaded
if not pcall(require, "lazygit") then
	return
end

-- Setup key mappings to open lazygit
vim.api.nvim_set_keymap("n", "<leader>lg", ":LazyGit<CR>", { noremap = true, silent = true })
