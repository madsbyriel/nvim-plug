vim.keymap.set("n", "<leader>t", function()
    require("neo-tree.command").execute({ toggle = true })
end, { desc = "Toggle file tree" })
