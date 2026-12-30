vim.pack.add({
	"https://github.com/stevearc/conform.nvim",
})
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		nix = { "nixfmt" },
		cs = { "csharpier" },
		typescript = { "prettier" },
		javascript = { "prettier" },
		vue = { "prettier" },
		cpp = { "clang-format" },
		c = { "clang-format" },
		json = { "jq" },
		jsonc = { "jq" },
		make = { "bake" },
		rust = { "rustfmt" },
		python = { "black" },
	},
})
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		require("conform").format({ bufnr = args.buf })
	end,
})
