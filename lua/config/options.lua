local opt = vim.opt

opt.termguicolors = true
opt.background = "dark"

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.scrolloff = 8

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

opt.hlsearch = false
opt.incsearch = true

opt.clipboard = "unnamedplus"
opt.updatetime = 50

-- Don't touch the file's trailing newline or BOM
opt.fixeol = false
opt.bomb = false
