local status_bufferline, bufferline = pcall(require, "bufferline")
if not status_bufferline then
	return
end

-- VS Code-like bufferline setup
bufferline.setup({
	options = {
		mode = "buffers", -- set to "tabs" to only show tabpages instead
		style_preset = bufferline.style_preset.default, -- or bufferline.style_preset.minimal,
		themable = true,
		numbers = "none",
		close_command = "bdelete! %d",
		right_mouse_command = "bdelete! %d",
		left_mouse_command = "buffer %d",
		middle_mouse_command = nil,
		
		-- Icon settings
		indicator = {
			icon = '▎', -- VS Code-like indicator
			style = 'icon',
		},
		
		-- Close icons (fixing the FAAC issue)
		buffer_close_icon = '×',
		modified_icon = '●',
		close_icon = '',
		left_trunc_marker = '',
		right_trunc_marker = '',
		
		-- Layout and appearance
		max_name_length = 30,
		max_prefix_length = 30,
		truncate_names = true,
		tab_size = 21,
		diagnostics = "nvim_lsp",
		diagnostics_update_in_insert = false,
		
		-- VS Code-like colors and styling
		color_icons = true,
		show_buffer_icons = true,
		show_buffer_close_icons = true,
		show_close_icon = true,
		show_tab_indicators = true,
		show_duplicate_prefix = true,
		persist_buffer_sort = true,
		
		-- Separator style
		separator_style = "thin", -- "slant" | "slope" | "thick" | "thin" | { 'any', 'any' }
		enforce_regular_tabs = true,
		always_show_bufferline = true,
		
		-- Diagnostics indicator
		diagnostics_indicator = function(count, level, diagnostics_dict, context)
			local icon = level:match("error") and " " or " "
			return " " .. icon .. count
		end,
		
		-- Custom areas
		custom_areas = {
			right = function()
				local result = {}
				local seve = vim.diagnostic.severity
				local error = #vim.diagnostic.get(0, {severity = seve.ERROR})
				local warning = #vim.diagnostic.get(0, {severity = seve.WARN})
				local info = #vim.diagnostic.get(0, {severity = seve.INFO})
				local hint = #vim.diagnostic.get(0, {severity = seve.HINT})

				if error ~= 0 then
					table.insert(result, {text = "  " .. error, fg = "#EC5241"})
				end

				if warning ~= 0 then
					table.insert(result, {text = "  " .. warning, fg = "#EFB839"})
				end

				if hint ~= 0 then
					table.insert(result, {text = "  " .. hint, fg = "#A3BA5E"})
				end

				if info ~= 0 then
					table.insert(result, {text = "  " .. info, fg = "#7EA9A7"})
				end
				return result
			end,
		},
	},
	
	-- VS Code-like highlights
	highlights = {
		fill = {
			bg = "#181818",
		},
		background = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		tab = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		tab_selected = {
			fg = "#ffffff",
			bg = "#1e1e1e",
		},
		tab_separator = {
			fg = "#2d2d30",
			bg = "#2d2d30",
		},
		tab_separator_selected = {
			fg = "#1e1e1e",
			bg = "#1e1e1e",
		},
		tab_close = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		close_button = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		close_button_visible = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		close_button_selected = {
			fg = "#ffffff",
			bg = "#1e1e1e",
		},
		buffer_visible = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		buffer_selected = {
			fg = "#ffffff",
			bg = "#1e1e1e",
			bold = true,
			italic = false,
		},
		numbers = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		numbers_visible = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		numbers_selected = {
			fg = "#ffffff",
			bg = "#1e1e1e",
			bold = true,
			italic = false,
		},
		diagnostic = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		diagnostic_visible = {
			fg = "#969696",
			bg = "#2d2d30",
		},
		diagnostic_selected = {
			fg = "#ffffff",
			bg = "#1e1e1e",
			bold = true,
			italic = false,
		},
		hint = {
			fg = "#7EA9A7",
			sp = "#7EA9A7",
			bg = "#2d2d30",
		},
		hint_visible = {
			fg = "#7EA9A7",
			bg = "#2d2d30",
		},
		hint_selected = {
			fg = "#7EA9A7",
			bg = "#1e1e1e",
			sp = "#7EA9A7",
			bold = true,
			italic = false,
		},
		hint_diagnostic = {
			fg = "#7EA9A7",
			sp = "#7EA9A7",
			bg = "#2d2d30",
		},
		hint_diagnostic_visible = {
			fg = "#7EA9A7",
			bg = "#2d2d30",
		},
		hint_diagnostic_selected = {
			fg = "#7EA9A7",
			bg = "#1e1e1e",
			sp = "#7EA9A7",
			bold = true,
			italic = false,
		},
		info = {
			fg = "#7EA9A7",
			sp = "#7EA9A7",
			bg = "#2d2d30",
		},
		info_visible = {
			fg = "#7EA9A7",
			bg = "#2d2d30",
		},
		info_selected = {
			fg = "#7EA9A7",
			bg = "#1e1e1e",
			sp = "#7EA9A7",
			bold = true,
			italic = false,
		},
		info_diagnostic = {
			fg = "#7EA9A7",
			sp = "#7EA9A7",
			bg = "#2d2d30",
		},
		info_diagnostic_visible = {
			fg = "#7EA9A7",
			bg = "#2d2d30",
		},
		info_diagnostic_selected = {
			fg = "#7EA9A7",
			bg = "#1e1e1e",
			sp = "#7EA9A7",
			bold = true,
			italic = false,
		},
		warning = {
			fg = "#EFB839",
			sp = "#EFB839",
			bg = "#2d2d30",
		},
		warning_visible = {
			fg = "#EFB839",
			bg = "#2d2d30",
		},
		warning_selected = {
			fg = "#EFB839",
			bg = "#1e1e1e",
			sp = "#EFB839",
			bold = true,
			italic = false,
		},
		warning_diagnostic = {
			fg = "#EFB839",
			sp = "#EFB839",
			bg = "#2d2d30",
		},
		warning_diagnostic_visible = {
			fg = "#EFB839",
			bg = "#2d2d30",
		},
		warning_diagnostic_selected = {
			fg = "#EFB839",
			bg = "#1e1e1e",
			sp = "#EFB839",
			bold = true,
			italic = false,
		},
		error = {
			fg = "#EC5241",
			bg = "#2d2d30",
			sp = "#EC5241",
		},
		error_visible = {
			fg = "#EC5241",
			bg = "#2d2d30",
		},
		error_selected = {
			fg = "#EC5241",
			bg = "#1e1e1e",
			sp = "#EC5241",
			bold = true,
			italic = false,
		},
		error_diagnostic = {
			fg = "#EC5241",
			bg = "#2d2d30",
			sp = "#EC5241",
		},
		error_diagnostic_visible = {
			fg = "#EC5241",
			bg = "#2d2d30",
		},
		error_diagnostic_selected = {
			fg = "#EC5241",
			bg = "#1e1e1e",
			sp = "#EC5241",
			bold = true,
			italic = false,
		},
		modified = {
			fg = "#EFB839",
			bg = "#2d2d30",
		},
		modified_visible = {
			fg = "#EFB839",
			bg = "#2d2d30",
		},
		modified_selected = {
			fg = "#EFB839",
			bg = "#1e1e1e",
		},
		duplicate_selected = {
			fg = "#969696",
			bg = "#1e1e1e",
			italic = false,
		},
		duplicate_visible = {
			fg = "#969696",
			bg = "#2d2d30",
			italic = false,
		},
		duplicate = {
			fg = "#969696",
			bg = "#2d2d30",
			italic = false,
		},
		separator_selected = {
			fg = "#1e1e1e",
			bg = "#1e1e1e",
		},
		separator_visible = {
			fg = "#2d2d30",
			bg = "#2d2d30",
		},
		separator = {
			fg = "#2d2d30",
			bg = "#2d2d30",
		},
		indicator_visible = {
			fg = "#2d2d30",
			bg = "#2d2d30",
		},
		indicator_selected = {
			fg = "#007ACC",
			bg = "#1e1e1e",
		},
		pick_selected = {
			fg = "#ffffff",
			bg = "#1e1e1e",
			bold = true,
			italic = false,
		},
		pick_visible = {
			fg = "#969696",
			bg = "#2d2d30",
			bold = true,
			italic = false,
		},
		pick = {
			fg = "#969696",
			bg = "#2d2d30",
			bold = true,
			italic = false,
		},
		offset_separator = {
			fg = "#2d2d30",
			bg = "#2d2d30",
		},
		trunc_marker = {
			fg = "#969696",
			bg = "#2d2d30",
		},
	},
})

-- VS Code-like keymaps
vim.api.nvim_set_keymap("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>bd", "<cmd>BufferLinePickClose<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>bp", "<cmd>BufferLinePick<CR>", { noremap = true, silent = true })
