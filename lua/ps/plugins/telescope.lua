local telescope_setup, telescope = pcall(require, "telescope")
local trouble = require("trouble")
if not telescope_setup then
	return
end

local actions_setup, actions = pcall(require, "telescope.actions")
if not actions_setup then
	return
end

telescope.setup({
	defaults = {
		mappings = {
			i = {
				["<C-k>"] = actions.move_selection_previous,
				["<C-j>"] = actions.move_selection_next,
				["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
				["<C-t>"] = trouble.open_with_trouble,
			},
			n = { ["<C-t>"] = trouble.open_with_trouble },
		},
	},
})

-- Safely load extensions
local function load_extension(extension_name)
    local success, _ = pcall(telescope.load_extension, extension_name)
    if not success then
        vim.notify("Failed to load telescope extension: " .. extension_name, vim.log.levels.WARN)
    end
end

-- Only load lazygit extension
load_extension("lazygit")
