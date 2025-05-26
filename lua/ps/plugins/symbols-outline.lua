local status_symbols_outline, symbols_outline = pcall(require, "symbols-outline")
if not status_symbols_outline then
	return
end

symbols_outline.setup()

-- Keybinding to open symbols-outline
vim.api.nvim_set_keymap("n", "<leader>so", ":SymbolsOutline<CR>", { noremap = true, silent = true })
