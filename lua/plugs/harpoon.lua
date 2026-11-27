local harpoon = require("harpoon")
harpoon:setup()

local map = vim.keymap.set
map("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon menu" })
map("n", "<leader>a", function() harpoon:list():add() end, { desc = "Harpoon add file" })

for i = 1, 4 do
    map("n", "<A-" .. i .. ">", function() harpoon:list():select(i) end, { desc = "Harpoon file " .. i })
end

map("n", "<C-S-P>", function() harpoon:list():prev() end, { desc = "Harpoon previous" })
map("n", "<C-S-N>", function() harpoon:list():next() end, { desc = "Harpoon next" })
