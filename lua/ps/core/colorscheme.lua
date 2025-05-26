-- vim.cmd("colorscheme gruvbox")

-- vim.o.background = "dark" -- for dark mode
-- Additional settings specific to the colorscheme
-- vim.g.gruvbox_contrast_dark = "hard"

-- vim.api.nvim_set_hl(0, "LineNr", { fg = "#5eacd3" })
-- More custom highlight settings can be added here

-- Set Sonokai color scheme style
vim.g.sonokai_style = "atlantis"

-- Try to load the colorscheme and use a fallback if it fails
local status_ok, _ = pcall(vim.cmd, "colorscheme sonokai") -- Change from "Sonokai" to "sonokai" (lowercase)
if not status_ok then
  vim.notify("Colorscheme sonokai not found, using default", vim.log.levels.WARN)
  vim.cmd("colorscheme default") -- Fallback to default colorscheme
  return
end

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
