-- Pick a colorscheme with the THEME env var, e.g. `THEME=gruvbox nvim`
local themes = {
    catppuccin = "catppuccin-mocha",
    cyberpunk = "cyberpunk",
    gruvbox = "gruvbox",
    sandstorm = "sandstorm",
    evergreen = "evergreen",
    templeos = "templeos",
}

local colorscheme = themes[os.getenv("THEME") or ""] or themes.catppuccin

vim.o.background = "dark"
vim.cmd.colorscheme(colorscheme)
