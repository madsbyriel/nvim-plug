require("noice").setup({
    lsp = {
        -- Render LSP markdown (hover docs, cmp docs) with treesitter
        override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
            ["vim.lsp.util.stylize_markdown"] = true,
            ["cmp.entry.get_documentation"] = true,
        },
    },
    presets = {
        bottom_search = true,         -- classic bottom cmdline for search
        command_palette = true,       -- cmdline and popupmenu together
        long_message_to_split = true, -- long messages go to a split
    },
})
