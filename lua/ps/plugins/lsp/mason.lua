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
    "r_language_server",
    "ruff_lsp",
    "pylsp",
    "sourcery",
    "pyre",
    "jedi_language_server",
    "clangd",
    "omnisharp_mono",
    "omnisharp",
    "biome",
    "vtsls",
    "tsserver",
    "quick_lint_js",
    "jdtls",
    "jsonls",
    "html",
    "docker_compose_language_service",
    "dockerls",
    "unocss",
    "cssmodules_ls",
    "cssls",
    "omnisharp",
    "omnisharp_mono",
    "arduino_language_server",
    "angularls",
    "hydra_lsp",
    "lemminx",
    "vuels",
    "volar",
    "zls",
    "vtsls",
    "tsserver",
    "biome",
    "terraformls",
    "rust_analyzer",
    "sqlls",
    "matlab_ls",
    "marksman",
    "ltex",
  }
})

mason_null_ls.setup({
  ensure_installed = {
    "prettier",
    "stylua",
    "eslint_d",
  }
})
