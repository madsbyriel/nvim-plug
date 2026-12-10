vim.g.mapleader = " "

require("config.options")
require("config.plugins")

-- Plugin setup, one file per plugin in lua/plugs/
for _, name in ipairs({
    "telescope",
    "lualine",
    "neo-tree",
    "mason",
    "lsp",
    "nvimcmp",
    "treesitter",
    "harpoon",
    "markdown",
    "blame",
    "noice",
    "dap",
    "avante",
--    "supermaven",
}) do
    require("plugs." .. name)
end

require("config.theme")
require("config.keymaps")
