local status_ok, flash = pcall(require, "flash")
if not status_ok then
	vim.notify("Flash not found, please run :PackerSync first", vim.log.levels.WARN)
	return
end

-- Simple Flash setup with hop-like functionality
flash.setup({
	-- Labels used for jump targets (same as hop)
	labels = "etovxqpdygfblzhckisuran",
	
	-- Search configuration
	search = {
		mode = "exact",
		incremental = false,
		wrap = true,
		max_length = false,
	},
	
	-- Jump configuration
	jump = {
		autojump = false,
		pos = "start",
		history = false,
		register = false,
		nohlsearch = false,
	},
	
	-- Label configuration
	label = {
		after = true,
		before = false,
		style = "overlay",
		reuse = "lowercase",
		distance = true,
		min_pattern_length = 0,
	},
	
	-- Highlight configuration
	highlight = {
		backdrop = true,
		matches = true,
		priority = 5000,
		groups = {
			match = "FlashMatch",
			current = "FlashCurrent", 
			backdrop = "FlashBackdrop",
			label = "FlashLabel",
		},
	},
	
	-- Modes
	modes = {
		search = {
			enabled = true,
		},
		char = {
			enabled = true,
			keys = { "f", "F", "t", "T", ";", "," },
		},
		treesitter = {
			enabled = true,
		},
	},
})

-- Custom VS Code-like highlight colors
vim.api.nvim_set_hl(0, "FlashBackdrop", { fg = "#545454" })
vim.api.nvim_set_hl(0, "FlashMatch", { bg = "#264f78", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "FlashCurrent", { bg = "#613315", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "FlashLabel", { bg = "#007ACC", fg = "#ffffff", bold = true })

-- Keymaps to match hop functionality
local keymap = vim.keymap

-- Flash jump to lines (equivalent to hop line)
keymap.set("n", "<leader>hl", function()
	flash.jump({
		pattern = "^",
		search = { mode = "search" },
	})
end, { silent = true, desc = "Flash to a line" })

-- Flash jump to words (equivalent to hop word) 
keymap.set("n", "<leader>hw", function()
	flash.jump({
		pattern = [[\w\+]],  -- Match whole words (one or more word characters)
		search = { 
			mode = "search",
			wrap = true,
		}
	})
end, { silent = true, desc = "Flash to a word" })

-- Flash jump to characters (equivalent to hop char)
keymap.set("n", "<leader>hc", function()
	-- Get character input
	vim.ui.input({ prompt = "Flash to char: " }, function(char)
		if char and char ~= "" then
			flash.jump({
				pattern = vim.pesc(char),
			})
		end
	end)
end, { silent = true, desc = "Flash to a character" })

-- Additional flash motions
keymap.set({ "n", "x", "o" }, "s", function()
	flash.jump()
end, { desc = "Flash" })

keymap.set({ "n", "x", "o" }, "S", function()
	flash.treesitter()
end, { desc = "Flash Treesitter" })
