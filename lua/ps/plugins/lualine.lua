local status, lualine = pcall(require, "lualine")
if not status then
	return
end

-- Dracula color palette
local dracula_colors = {
	bg = "#282A36",
	fg = "#F8F8F2",
	yellow = "#F1FA8C",
	cyan = "#8BE9FD",
	green = "#50FA7B",
	orange = "#FFB86C",
	magenta = "#FF79C6",
	blue = "#BD93F9",
	red = "#FF5555",
}

-- Custom lualine theme based on Dracula colors
local dracula_theme = {
	normal = {
		a = { fg = dracula_colors.bg, bg = dracula_colors.green, gui = "bold" },
		b = { fg = dracula_colors.fg, bg = dracula_colors.bg },
		c = { fg = dracula_colors.fg, bg = dracula_colors.bg },
	},
	insert = {
		a = { fg = dracula_colors.bg, bg = dracula_colors.blue, gui = "bold" },
		b = { fg = dracula_colors.fg, bg = dracula_colors.bg },
	},
	visual = {
		a = { fg = dracula_colors.bg, bg = dracula_colors.magenta, gui = "bold" },
		b = { fg = dracula_colors.fg, bg = dracula_colors.bg },
	},
	replace = {
		a = { fg = dracula_colors.bg, bg = dracula_colors.red, gui = "bold" },
		b = { fg = dracula_colors.fg, bg = dracula_colors.bg },
	},
	command = {
		a = { fg = dracula_colors.bg, bg = dracula_colors.orange, gui = "bold" },
		b = { fg = dracula_colors.fg, bg = dracula_colors.bg },
	},
	inactive = {
		a = { fg = dracula_colors.fg, bg = dracula_colors.bg, gui = "bold" },
		b = { fg = dracula_colors.fg, bg = dracula_colors.bg },
		c = { fg = dracula_colors.fg, bg = dracula_colors.bg },
	},
}

-- Setup lualine with the custom Dracula theme
lualine.setup({
	options = {
		theme = dracula_theme,
	},
})
