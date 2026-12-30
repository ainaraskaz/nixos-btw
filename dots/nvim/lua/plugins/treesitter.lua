vim.pack.add({
	"https://github.com/nvim-treesitter/nvim-treesitter",
})
require("nvim-treesitter").install({ "nix", "c", "lua", "vue", "html", "typescript", "cpp", "make", "rust" })
