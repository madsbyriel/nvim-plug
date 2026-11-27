-- Advertise nvim-cmp's completion capabilities to every LSP server
vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
})
