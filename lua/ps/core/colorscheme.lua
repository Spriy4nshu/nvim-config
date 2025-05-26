-- vim.cmd("colorscheme gruvbox")

-- vim.o.background = "dark" -- for dark mode
-- Additional settings specific to the colorscheme
-- vim.g.gruvbox_contrast_dark = "hard"

-- vim.api.nvim_set_hl(0, "LineNr", { fg = "#5eacd3" })
-- More custom highlight settings can be added here

-- Set the colorscheme to Dracula

-- Set Sonokai color scheme style
vim.g.sonokai_style = "atlantis"
vim.cmd("colorscheme Sonokai")
-- local status, n = pcall(require, "gruvbox")
-- if not status then
-- 	return
-- end
--
-- n.setup({
-- 	contrast = "hard",
-- 	overrides = {
-- 		Constant = { link = "GruvboxPurpleBold" },
-- 		StorageClass = { fg = "#98A254", bold = true },
-- 		Type = { link = "GruvboxYellowBold" },
-- 		Identifier = { link = "GruvboxBlue" },
-- 		["@parameter"] = { link = "GruvboxYellow" },
-- 		["@variable.builtin"] = { link = "GruvboxYellowBold" },
-- 		["@text.uri"] = {},
-- 		htmlArg = { link = "GruvboxRed" },
-- 		Conditional = { link = "GruvboxRedBold" },
-- 		Statement = { link = "GruvboxRedBold" },
-- 		Repeat = { link = "GruvboxRedBold" },
-- 		Label = { link = "GruvboxRedBold" },
-- 		Keyword = { link = "GruvboxRedBold" },
-- 		Tag = { link = "GruvboxRedBold" },
-- 		Special = { link = "GruvboxOrangeBold" },
-- 	},
-- })
