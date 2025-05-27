-- Make sure compatibility is loaded
require("ps.core.compatibility").setup()

-- Load lspconfig
local status_ok, lspconfig = pcall(require, "lspconfig")
if not status_ok then
  vim.notify("lspconfig plugin not found, please run :PackerSync first", vim.log.levels.WARN)
  return
end

-- import cmp-nvim-lsp plugin safely
local cmp_nvim_lsp_status, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if not cmp_nvim_lsp_status then
	return
end

local keymap = vim.keymap -- for conciseness

-- enable keybinds only for when lsp server available
local on_attach = function(client, bufnr)
	-- keybind options
	local opts = { noremap = true, silent = true, buffer = bufnr }

	-- set keybinds
	keymap.set("n", "gf", "<cmd>Lspsaga lsp_finder<CR>", opts) -- show definition, references
	keymap.set("n", "gD", "<Cmd>lua vim.lsp.buf.declaration()<CR>", opts) -- got to declaration
	keymap.set("n", "gd", "<cmd>Lspsaga peek_definition<CR>", opts) -- see definition and make edits in window
	keymap.set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts) -- go to implementation
	keymap.set("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts) -- see available code actions
	keymap.set("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", opts) -- smart rename
	keymap.set("n", "<leader>D", "<cmd>Lspsaga show_line_diagnostics<CR>", opts) -- show  diagnostics for line
	keymap.set("n", "<leader>d", "<cmd>Lspsaga show_cursor_diagnostics<CR>", opts) -- show diagnostics for cursor
	keymap.set("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", opts) -- jump to previous diagnostic in buffer
	keymap.set("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", opts) -- jump to next diagnostic in buffer
	keymap.set("n", "K", "<cmd>Lspsaga hover_doc<CR>", opts) -- show documentation for what is under cursor
	keymap.set("n", "<leader>o", "<cmd>LSoutlineToggle<CR>", opts) -- see outline on right hand side

	-- typescript specific keymaps
	if client.name == "ts_ls" then
		-- Basic LSP keymaps for TypeScript
		keymap.set("n", "<leader>rf", "<cmd>lua vim.lsp.buf.rename()<CR>", opts) -- rename symbol
		keymap.set("n", "<leader>oi", "<cmd>lua vim.lsp.buf.code_action()<CR>", opts) -- code actions
	end
end

-- used to enable autocompletion (assign to every lsp server config)
local capabilities = cmp_nvim_lsp.default_capabilities()

-- Change the Diagnostic symbols in the sign column (gutter)
local signs = { Error = " ", Warn = " ", Hint = "ﴞ ", Info = " " }
for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end

-- Only configure language servers that are installed via Mason
-- Check if server is available before configuring
local function setup_server(server_name, config)
  local ok, _ = pcall(function()
    lspconfig[server_name].setup(config or {
      capabilities = capabilities,
      on_attach = on_attach,
    })
  end)
  if not ok then
    vim.notify("Failed to setup " .. server_name .. " - server may not be installed", vim.log.levels.WARN)
  end
end

-- Configure HTML server
setup_server("html")

-- Configure TypeScript server
setup_server("ts_ls")

-- Configure CSS server
setup_server("cssls")

-- Configure JSON server
setup_server("jsonls")

-- Configure Python server
setup_server("pylsp")

-- Configure Lua server (with special settings)
setup_server("lua_ls", {
	capabilities = capabilities,
	on_attach = on_attach,
	settings = {
		Lua = {
			-- make the language server recognize "vim" global
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				-- make language server aware of runtime files
				library = {
					[vim.fn.expand("$VIMRUNTIME/lua")] = true,
					[vim.fn.stdpath("config") .. "/lua"] = true,
				},
			},
		},
	},
})

-- Configure C/C++ server
setup_server("clangd")

-- Configure Rust server
setup_server("rust_analyzer")

-- Configure Markdown server
setup_server("marksman")
