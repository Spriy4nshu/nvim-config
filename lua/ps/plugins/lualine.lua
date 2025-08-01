local status, lualine = pcall(require, "lualine")
if not status then
	return
end

-- VS Code color palette
local vscode_colors = {
	bg = "#1e1e1e",
	bg2 = "#252526",
	fg = "#d4d4d4",
	fg2 = "#cccccc",
	blue = "#007ACC",
	green = "#4EC9B0",
	orange = "#CE9178",
	yellow = "#DCDCAA", 
	red = "#F44747",
	purple = "#C586C0",
	cyan = "#9CDCFE",
	gray = "#858585",
}

-- VS Code-like lualine theme
local vscode_theme = {
	normal = {
		a = { fg = vscode_colors.bg, bg = vscode_colors.blue, gui = "bold" },
		b = { fg = vscode_colors.fg, bg = vscode_colors.bg2 },
		c = { fg = vscode_colors.fg2, bg = vscode_colors.bg },
	},
	insert = {
		a = { fg = vscode_colors.bg, bg = vscode_colors.green, gui = "bold" },
		b = { fg = vscode_colors.fg, bg = vscode_colors.bg2 },
		c = { fg = vscode_colors.fg2, bg = vscode_colors.bg },
	},
	visual = {
		a = { fg = vscode_colors.bg, bg = vscode_colors.purple, gui = "bold" },
		b = { fg = vscode_colors.fg, bg = vscode_colors.bg2 },
		c = { fg = vscode_colors.fg2, bg = vscode_colors.bg },
	},
	replace = {
		a = { fg = vscode_colors.bg, bg = vscode_colors.red, gui = "bold" },
		b = { fg = vscode_colors.fg, bg = vscode_colors.bg2 },
		c = { fg = vscode_colors.fg2, bg = vscode_colors.bg },
	},
	command = {
		a = { fg = vscode_colors.bg, bg = vscode_colors.orange, gui = "bold" },
		b = { fg = vscode_colors.fg, bg = vscode_colors.bg2 },
		c = { fg = vscode_colors.fg2, bg = vscode_colors.bg },
	},
	inactive = {
		a = { fg = vscode_colors.gray, bg = vscode_colors.bg2 },
		b = { fg = vscode_colors.gray, bg = vscode_colors.bg },
		c = { fg = vscode_colors.gray, bg = vscode_colors.bg },
	},
}

-- Setup lualine with VS Code theme
lualine.setup({
	options = {
		theme = vscode_theme,
		component_separators = { left = '', right = '' },
		section_separators = { left = '', right = '' },
		disabled_filetypes = {
			statusline = {},
			winbar = {},
		},
		ignore_focus = {},
		always_divide_middle = true,
		globalstatus = true,
		refresh = {
			statusline = 1000,
			tabline = 1000,
			winbar = 1000,
		}
	},
	sections = {
		lualine_a = {'mode'},
		lualine_b = {
			'branch', 
			{
				'diff',
				colored = true,
				symbols = {added = ' ', modified = ' ', removed = ' '},
			}
		},
		lualine_c = {
			{
				'filename',
				file_status = true,
				newfile_status = false,
				path = 1, -- 0: Just the filename, 1: Relative path, 2: Absolute path, 3: Absolute path with ~ as the home directory
				shorting_target = 40,
				symbols = {
					modified = '[+]',
					readonly = '[RO]',
					unnamed = '[No Name]',
					newfile = '[New]',
				}
			}
		},
		lualine_x = {
			{
				'diagnostics',
				sources = { 'nvim_diagnostic', 'nvim_lsp' },
				symbols = { error = ' ', warn = ' ', info = ' ', hint = ' ' },
				diagnostics_color = {
					color_error = { fg = vscode_colors.red },
					color_warn = { fg = vscode_colors.yellow },
					color_info = { fg = vscode_colors.cyan },
					color_hint = { fg = vscode_colors.green },
				},
			},
			'encoding',
			'fileformat',
			'filetype'
		},
		lualine_y = {'progress'},
		lualine_z = {'location'}
	},
	inactive_sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = {'filename'},
		lualine_x = {'location'},
		lualine_y = {},
		lualine_z = {}
	},
	tabline = {},
	winbar = {},
	inactive_winbar = {},
	extensions = { 'nvim-tree', 'telescope' }
})
