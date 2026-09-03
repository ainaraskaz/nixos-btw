vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/ibhagwan/fzf-lua",
	"https://github.com/L3MON4D3/LuaSnip",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/windwp/nvim-ts-autotag",
})
require("oil").setup()
require("nvim-ts-autotag").setup({
	opts = {
		enable_close = true,
		enable_rename = true,
		enable_close_on_slash = false,
	},
})
