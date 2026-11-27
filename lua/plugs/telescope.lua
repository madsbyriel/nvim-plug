local telescope = require("telescope")
local builtin = require("telescope.builtin")

pcall(telescope.load_extension, "fzf")

vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>ps", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>pb", builtin.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>ph", builtin.help_tags, { desc = "Help tags" })
