require('render-markdown').setup({
    completions = { lsp = { enabled = true } },
    file_types = { "markdown", "Avante" }, -- also render avante.nvim's sidebar
})
