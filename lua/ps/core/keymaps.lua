vim.g.mapleader = " "

local keymap = vim.keymap

-- general keymaps

keymap.set("i", "fj", "<ESC>")

keymap.set("n", "<leader>nh", ":nohl<CR>")

keymap.set("n", "x", '"_x')

keymap.set("n", "<leader>+", "<C-a>")
keymap.set("n", "<leader>-", "<C-x>")

keymap.set("n", "<leader>sv", "<C-w>v")
keymap.set("n", "<leader>sh", "<C-w>s")
keymap.set("n", "<leader>se", "<C-w>=")
keymap.set("n", "<leader>sx", ":close<CR>")

keymap.set("n", "<leader>to", ":tabnew<CR>")
keymap.set("n", "<leader>tx", ":tabclose<CR>")
keymap.set("n", "<leader>tn", ":tabn<CR>")
keymap.set("n", "<leader>tp", ":tabp<CR>")

-- plugin keymap
-- vim-maximizer
keymap.set("n", "<leader>sm", ":MaximizerToggle<CR>")

-- nvim-tree
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

-- telescope
keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>")
keymap.set("n", "<leader>fc", "<cmd>Telescope grep_string<cr>")
keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>")
keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<cr>")

-- hop
keymap.set("n", "<leader>hl", "<cmd>HopLine<CR>", { silent = true, desc = "Hop to a line" })
keymap.set("n", "<leader>hw", "<cmd>HopWord<CR>", { silent = true, desc = "Hop to a word" })
keymap.set("n", "<leader>hc", "<cmd>HopChar1<CR>", { silent = true, desc = "Hop to a character" })

-- trouble
keymap.set("n", "<leader>xx", function()
	require("trouble").toggle()
end)
keymap.set("n", "<leader>xw", function()
	require("trouble").toggle("workspace_diagnostics")
end)
keymap.set("n", "<leader>xd", function()
	require("trouble").toggle("document_diagnostics")
end)
keymap.set("n", "<leader>xq", function()
	require("trouble").toggle("quickfix")
end)
keymap.set("n", "<leader>xl", function()
	require("trouble").toggle("loclist")
end)
keymap.set("n", "gR", function()
	require("trouble").toggle("lsp_references")
end)

-- Toggle Autocomplete
keymap.set("n", "<leader>ac", function()
	_G.cmp_enabled = not _G.cmp_enabled
	if _G.cmp_enabled then
		print("nvim-cmp enabled")
	else
		print("nvim-cmp disabled")
	end
end)

local copilot_enabled = true
keymap.set("n", "<leader>co", function()
  if copilot_enabled then
    vim.cmd("Copilot disable")
    copilot_enabled = false
	print("Copilot disabled")
  else
    vim.cmd("Copilot enable")
    copilot_enabled = true
	print("Copilot enabled")
  end
end, { noremap = true, silent = true })

-- save file
vim.keymap.set("n", "<C-s>", ":w<CR>")
vim.keymap.set("i", "<C-s>", "<ESC>:w<CR>a")

-- close buffer
keymap.set("n", "<Leader>bx", ":bd<CR>", { noremap = true, silent = true })
