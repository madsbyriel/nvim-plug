-- Only non-default options are listed here
local function macro_recording()
    local reg = vim.fn.reg_recording()
    return reg ~= "" and ("Recording @" .. reg) or ""
end

require("lualine").setup({
    options = {
        refresh = { statusline = 100, tabline = 100, winbar = 100 },
    },
    sections = {
        lualine_y = {},
        lualine_z = { macro_recording },
    },
})
