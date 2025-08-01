-- VS Code-like theme setup using tokyonight as base
require("tokyonight").setup({
  style = "night", -- The theme comes in three styles, `storm`, `moon`, a darker variant `night` and `day`
  light_style = "day", -- The theme is used when the background is set to light
  transparent = false, -- Enable this to disable setting the background color
  terminal_colors = true, -- Configure the colors used when opening a `:terminal` in Neovim
  styles = {
    -- Style to be applied to different syntax groups
    -- Value is any valid attr-list value for `:help nvim_set_hl`
    comments = { italic = false }, -- Remove italic and keep comments normal
    keywords = { italic = false },
    functions = {},
    variables = {},
    -- Background styles. Can be "dark", "transparent" or "normal"
    sidebars = "dark", -- style for sidebars, see below
    floats = "dark", -- style for floating windows
  },
  sidebars = { "qf", "help", "NvimTree" }, -- Set a darker background on sidebar-like windows
  day_brightness = 0.3, -- Adjusts the brightness of the colors of the **Day** style. Number between 0 and 1, from dull to vibrant colors
  hide_inactive_statusline = false, -- Enabling this option, will hide inactive statuslines and replace them with a thin border instead. Should work with the standard **StatusLine** and **LuaLine**.
  dim_inactive = false, -- dims inactive windows
  lualine_bold = false, -- When `true`, section headers in the lualine theme will be bold

  --- You can override specific color groups to use other groups or a hex color
  --- function will be called with a ColorScheme table
  on_colors = function(colors)
    -- VS Code-like color adjustments
    colors.bg = "#1e1e1e"
    colors.bg_dark = "#181818"
    colors.bg_sidebar = "#252526"
    colors.bg_statusline = "#2d2d30"
    colors.fg = "#d4d4d4"
    colors.fg_dark = "#969696"
    colors.blue = "#007ACC"
    colors.green = "#d4d4d4" -- Make green same as foreground to remove highlighting
    colors.cyan = "#9CDCFE"
    colors.yellow = "#DCDCAA"
    colors.orange = "#CE9178"
    colors.red = "#F44747"
    colors.purple = "#C586C0"
    colors.comment = "#d4d4d4" -- Make comments same color as normal text
  end,

  --- You can override specific highlights to use other groups or a hex color
  --- function will be called with a Highlights and ColorScheme table
  on_highlights = function(hl, c)
    -- VS Code-like highlight adjustments
    hl.Normal = { fg = c.fg, bg = c.bg }
    hl.NormalFloat = { fg = c.fg, bg = c.bg_sidebar }
    hl.LineNr = { fg = "#858585" }
    hl.CursorLineNr = { fg = "#ffffff", bold = true }
    hl.Comment = { fg = c.fg, italic = false } -- Make comments same as normal text
    hl.Visual = { bg = "#264f78" }
    hl.Search = { bg = "#613315", fg = "#ffffff" }
    hl.CursorLine = { bg = "#2a2d2e" }
    
    -- Remove syntax highlighting colors - make everything the same
    hl.String = { fg = c.fg }
    hl.Constant = { fg = c.fg }
    hl.Character = { fg = c.fg }
    hl.Number = { fg = c.fg }
    hl.Boolean = { fg = c.fg }
    hl.Float = { fg = c.fg }
    hl.Identifier = { fg = c.fg }
    hl.Function = { fg = c.fg }
    hl.Statement = { fg = c.fg }
    hl.Conditional = { fg = c.fg }
    hl.Repeat = { fg = c.fg }
    hl.Label = { fg = c.fg }
    hl.Operator = { fg = c.fg }
    hl.Keyword = { fg = c.fg }
    hl.Exception = { fg = c.fg }
    hl.PreProc = { fg = c.fg }
    hl.Include = { fg = c.fg }
    hl.Define = { fg = c.fg }
    hl.Macro = { fg = c.fg }
    hl.PreCondit = { fg = c.fg }
    hl.Type = { fg = c.fg }
    hl.StorageClass = { fg = c.fg }
    hl.Structure = { fg = c.fg }
    hl.Typedef = { fg = c.fg }
    hl.Special = { fg = c.fg }
    hl.SpecialChar = { fg = c.fg }
    hl.Tag = { fg = c.fg }
    hl.Delimiter = { fg = c.fg }
    hl.SpecialComment = { fg = c.fg }
    hl.Debug = { fg = c.fg }
    
    -- Treesitter highlights - remove colors
    hl["@variable"] = { fg = c.fg }
    hl["@variable.builtin"] = { fg = c.fg }
    hl["@variable.parameter"] = { fg = c.fg }
    hl["@variable.member"] = { fg = c.fg }
    hl["@constant"] = { fg = c.fg }
    hl["@constant.builtin"] = { fg = c.fg }
    hl["@constant.macro"] = { fg = c.fg }
    hl["@module"] = { fg = c.fg }
    hl["@module.builtin"] = { fg = c.fg }
    hl["@label"] = { fg = c.fg }
    hl["@string"] = { fg = c.fg }
    hl["@string.documentation"] = { fg = c.fg }
    hl["@string.regexp"] = { fg = c.fg }
    hl["@string.escape"] = { fg = c.fg }
    hl["@string.special"] = { fg = c.fg }
    hl["@string.special.symbol"] = { fg = c.fg }
    hl["@string.special.url"] = { fg = c.fg }
    hl["@string.special.path"] = { fg = c.fg }
    hl["@character"] = { fg = c.fg }
    hl["@character.special"] = { fg = c.fg }
    hl["@boolean"] = { fg = c.fg }
    hl["@number"] = { fg = c.fg }
    hl["@number.float"] = { fg = c.fg }
    hl["@type"] = { fg = c.fg }
    hl["@type.builtin"] = { fg = c.fg }
    hl["@type.definition"] = { fg = c.fg }
    hl["@attribute"] = { fg = c.fg }
    hl["@property"] = { fg = c.fg }
    hl["@function"] = { fg = c.fg }
    hl["@function.builtin"] = { fg = c.fg }
    hl["@function.call"] = { fg = c.fg }
    hl["@function.macro"] = { fg = c.fg }
    hl["@constructor"] = { fg = c.fg }
    hl["@operator"] = { fg = c.fg }
    hl["@keyword"] = { fg = c.fg }
    hl["@keyword.function"] = { fg = c.fg }
    hl["@keyword.operator"] = { fg = c.fg }
    hl["@keyword.return"] = { fg = c.fg }
    hl["@keyword.conditional"] = { fg = c.fg }
    hl["@keyword.repeat"] = { fg = c.fg }
    hl["@keyword.import"] = { fg = c.fg }
    hl["@keyword.storage"] = { fg = c.fg }
    hl["@keyword.exception"] = { fg = c.fg }
    hl["@punctuation.delimiter"] = { fg = c.fg }
    hl["@punctuation.bracket"] = { fg = c.fg }
    hl["@punctuation.special"] = { fg = c.fg }
    hl["@comment"] = { fg = c.fg, italic = false }
    hl["@comment.documentation"] = { fg = c.fg, italic = false }
    hl["@comment.error"] = { fg = c.fg, italic = false }
    hl["@comment.warning"] = { fg = c.fg, italic = false }
    hl["@comment.todo"] = { fg = c.fg, italic = false }
    hl["@comment.note"] = { fg = c.fg, italic = false }
    
    -- Bufferline adjustments
    hl.BufferLineBackground = { fg = "#969696", bg = "#2d2d30" }
    hl.BufferLineBufferSelected = { fg = "#ffffff", bg = "#1e1e1e", bold = true }
    hl.BufferLineIndicatorSelected = { fg = "#007ACC", bg = "#1e1e1e" }
    
    -- NvimTree adjustments  
    hl.NvimTreeNormal = { fg = c.fg, bg = c.bg_sidebar }
    hl.NvimTreeNormalNC = { fg = c.fg, bg = c.bg_sidebar }
    hl.NvimTreeCursorLine = { bg = "#2a2d2e" }
  end,
})

-- Load the colorscheme
vim.cmd("colorscheme tokyonight-night")

-- Try to load VS Code theme if available, otherwise stick with customized tokyonight
local vscode_status, vscode = pcall(require, 'vscode')
if vscode_status then
  vscode.setup({
      style = 'dark',
      transparent = false,
      italic_comments = false, -- Disable italic comments
      disable_nvimtree_bg = true,
      color_overrides = {
          vscLineNumber = '#858585',
      },
      group_overrides = {
          Cursor = { fg = '#FFFFFF', bg = '#007ACC', bold = true },
          -- Remove all syntax highlighting
          Comment = { fg = '#d4d4d4', italic = false },
          String = { fg = '#d4d4d4' },
          Constant = { fg = '#d4d4d4' },
          Character = { fg = '#d4d4d4' },
          Number = { fg = '#d4d4d4' },
          Boolean = { fg = '#d4d4d4' },
          Float = { fg = '#d4d4d4' },
          Identifier = { fg = '#d4d4d4' },
          Function = { fg = '#d4d4d4' },
          Statement = { fg = '#d4d4d4' },
          Conditional = { fg = '#d4d4d4' },
          Repeat = { fg = '#d4d4d4' },
          Label = { fg = '#d4d4d4' },
          Operator = { fg = '#d4d4d4' },
          Keyword = { fg = '#d4d4d4' },
          Exception = { fg = '#d4d4d4' },
          PreProc = { fg = '#d4d4d4' },
          Include = { fg = '#d4d4d4' },
          Define = { fg = '#d4d4d4' },
          Macro = { fg = '#d4d4d4' },
          PreCondit = { fg = '#d4d4d4' },
          Type = { fg = '#d4d4d4' },
          StorageClass = { fg = '#d4d4d4' },
          Structure = { fg = '#d4d4d4' },
          Typedef = { fg = '#d4d4d4' },
          Special = { fg = '#d4d4d4' },
          SpecialChar = { fg = '#d4d4d4' },
          Tag = { fg = '#d4d4d4' },
          Delimiter = { fg = '#d4d4d4' },
          SpecialComment = { fg = '#d4d4d4' },
          Debug = { fg = '#d4d4d4' },
      }
  })
  vscode.load()
end

-- Set cursor line for better visibility
vim.opt.cursorline = true
