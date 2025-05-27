local mason_status, mason = pcall(require, "mason")
if not mason_status then
  return
end

local mason_lspconfig_status, mason_lspconfig = pcall(require, "mason-lspconfig")
if not mason_lspconfig_status then
  return
end

local mason_null_ls_status, mason_null_ls = pcall(require, "mason-null-ls")
if not mason_null_ls_status then
  return
end

mason.setup()

mason_lspconfig.setup({
  ensure_installed = {
    -- Web Development
    "html",
    "cssls",
    "ts_ls",  -- Updated TypeScript server (replaces deprecated tsserver)
    "emmet_ls",
    "tailwindcss",
    "jsonls",
    
    -- Python
    "pylsp",
    "ruff",  -- Updated from deprecated ruff_lsp
    
    -- Lua
    "lua_ls",
    
    -- Other languages
    "clangd",        -- C/C++
    "rust_analyzer", -- Rust
    "jdtls",         -- Java
    "dockerls",      -- Docker
    "marksman",      -- Markdown
  }
})

mason_null_ls.setup({
  ensure_installed = {
    "prettier",
    "stylua",
    "eslint_d",
  },
  -- Automatically set up with none-ls
  automatic_setup = true,
})
