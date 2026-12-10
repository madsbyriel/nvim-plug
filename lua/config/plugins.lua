-- vim-plug plugin list. Run ./install-plug.sh to bootstrap vim-plug, then :PlugInstall
local Plug = vim.fn["plug#"]

vim.call("plug#begin")

-- Colorschemes (pick with $THEME, see config/theme.lua)
Plug("catppuccin/nvim", { as = "catppuccin" })
Plug("madsbyriel/cyberpunk", { as = "cyberpunk" })
Plug("ellisonleao/gruvbox.nvim")
Plug("madsbyriel/sandstorm.nvim")
Plug("madsbyriel/evergreen.nvim")
Plug("lunarvim/templeos.nvim")

-- Shared dependencies
Plug("nvim-lua/plenary.nvim")
Plug("MunifTanjim/nui.nvim")
Plug("nvim-tree/nvim-web-devicons")
Plug("nvim-mini/mini.nvim")

-- UI
Plug("nvim-lualine/lualine.nvim")
Plug("folke/noice.nvim")
Plug("nvim-neo-tree/neo-tree.nvim", { tag = "v3.x" })
Plug("alessandropietrobelli/dotnet-tree.nvim")
Plug("MeanderingProgrammer/render-markdown.nvim")
Plug("FabijanZulj/blame.nvim")

-- Navigation
Plug("nvim-telescope/telescope.nvim")
Plug("nvim-telescope/telescope-fzf-native.nvim", { ["do"] = "make" })
Plug("ThePrimeagen/harpoon", { tag = "harpoon2" })

-- Treesitter (main branch; the old master branch broke on markdown)
Plug("nvim-treesitter/nvim-treesitter", { ["do"] = ":TSUpdate", tag = "main" })

-- LSP
Plug("neovim/nvim-lspconfig")
Plug("williamboman/mason.nvim")
Plug("williamboman/mason-lspconfig.nvim")
Plug("seblyng/roslyn.nvim")

-- Completion
Plug("hrsh7th/nvim-cmp")
Plug("hrsh7th/cmp-nvim-lsp")
Plug("hrsh7th/cmp-buffer")
Plug("hrsh7th/cmp-path")
Plug("hrsh7th/cmp-cmdline")
Plug("L3MON4D3/LuaSnip")
Plug("saadparwaiz1/cmp_luasnip")
-- Plug("supermaven-inc/supermaven-nvim")

-- AI assistant (Cursor-like)
Plug("ColinKennedy/mega.logging")
Plug("ColinKennedy/mega.cmdparse")
Plug("yetone/avante.nvim", { branch = "main", ["do"] = "make" })

-- Debugging
Plug("mfussenegger/nvim-dap")

vim.call("plug#end")
