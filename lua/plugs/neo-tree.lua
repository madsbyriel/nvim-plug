require("neo-tree").setup({
    -- Calling setup replaces the default source list, so keep the built-in ones
    sources = { "filesystem", "buffers", "git_status", "dotnet-tree" },

    -- Settings for the solution explorer (merged over dotnet-tree's defaults)
    ["dotnet-tree"] = {
        window = { position = "left", width = 40 },
    },
})

vim.keymap.set("n", "<leader>t", function()
    require("neo-tree.command").execute({ source = "filesystem", toggle = true })
end, { desc = "Toggle file tree" })

vim.keymap.set("n", "<leader>se", function()
    require("neo-tree.command").execute({ source = "dotnet-tree", toggle = true })
end, { desc = "Toggle .NET solution explorer" })
