local map = vim.keymap.set
local telescope = function(picker)
    return function() require("telescope.builtin")[picker]() end
end

map("n", "<leader>pv", vim.cmd.Ex, { desc = "File explorer (netrw)" })

-- LSP
map("n", "<leader>la", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>lr", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>ld", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "<leader>lf", function() vim.lsp.buf.format() end, { desc = "Format buffer" })
map("n", "<leader>lk", telescope("lsp_references"), { desc = "References" })
map("n", "<leader>li", telescope("lsp_implementations"), { desc = "Implementations" })
map("n", "<leader>le", telescope("diagnostics"), { desc = "Diagnostics list" })

-- Diagnostics
map("n", "<leader>es", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "<leader>ek", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Previous diagnostic" })
map("n", "<leader>ej", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next diagnostic" })

-- Git
map("n", "<leader>gb", telescope("git_branches"), { desc = "Git branches" })
map("n", "<leader>ls", telescope("git_status"), { desc = "Git status" })

-- Quickfix list
map("n", "<leader>qj", "<cmd>cnext<CR>", { desc = "Next quickfix item" })
map("n", "<leader>qk", "<cmd>cprevious<CR>", { desc = "Previous quickfix item" })
map("n", "<leader>qo", telescope("quickfix"), { desc = "Open quickfix in telescope" })
map("n", "<leader>qc", function() vim.fn.setqflist({}, "r") end, { desc = "Clear quickfix list" })
map("n", "<leader>qi", function()
    local pos = vim.api.nvim_win_get_cursor(0)
    vim.fn.setqflist({ {
        filename = vim.api.nvim_buf_get_name(0),
        lnum = pos[1],
        col = pos[2] + 1,
        text = "Manual mark",
    } }, "a")
    print("Added to quickfix list")
end, { desc = "Add cursor position to quickfix" })

-- Tabs
map("n", "<leader>bc", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" })
map("n", "<leader>bn", "<cmd>tabnew<CR>", { desc = "New empty tab" })

-- Misc
map("n", "<leader>cc", telescope("colorscheme"), { desc = "Pick colorscheme" })

-- Avante
map("n", "<leader>aa", "<cmd>AvanteAsk<CR>", { desc = "Avante: Ask" })
map("n", "<leader>ae", "<cmd>AvanteEdit<CR>", { desc = "Avante: Edit selection" })
map("n", "<leader>ar", "<cmd>AvanteRefresh<CR>", { desc = "Avante: Refresh" })
map("n", "<leader>an", "<cmd>AvanteChatNew<CR>", { desc = "Avante: New chat" })
map("n", "<leader>as", "<cmd>AvanteStop<CR>", { desc = "Avante: Stop generation" })
map("n", "<leader>ax", "<cmd>AvanteClear<CR>", { desc = "Avante: Clear chat" })
-- some keymaps that I didn't want to bind
-- map("n", "<leader>at", "<cmd>AvanteToggle<CR>", { desc = "Avante: Toggle" })
-- map("n", "<leader>ac", function() require("avante").toggle() end, { desc = "Avante: Toggle sidebar" })
-- map("n", "<leader>af", function() require("avante").focus() end, { desc = "Avante: Focus sidebar" })

-- Copy filepath of current open buffer from root
vim.keymap.set("n", "<leader>fp", function()
  local path = vim.fn.expand('%:.')
  vim.fn.setreg("+", path)
end, { desc = "Show and copy full file path" })
