vim.lsp.config("lua_ls", {
	on_init = function(client)
		if client.workspace_folders then
			local path = client.workspace_folders[1].name
			if
				path ~= vim.fn.stdpath("config")
				and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
			then
				return
			end
		end

		client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
			runtime = {
				version = "LuaJIT",
				path = {
					"lua/?.lua",
					"lua/?/init.lua",
				},
			},
			workspace = {
				checkThirdParty = false,
				library = {
					vim.env.VIMRUNTIME,
					-- For LSP Settings Type Annotations: https://github.com/neovim/nvim-lspconfig#lsp-settings-type-annotations
					vim.api.nvim_get_runtime_file("lua/lspconfig", false)[1],
				},
			},
		})
	end,
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim", "hl" },
			},
		},
	},
})
vim.lsp.config("clangd", {
	cmd = {
		"clangd",
		"--compile-commands-dir=build",
	},
})

vim.lsp.enable("lua_ls")
vim.lsp.enable("nixd")
vim.lsp.enable("stylua")
vim.lsp.enable("roslyn_ls") --csharp lsp
vim.lsp.enable("vtsls")
vim.lsp.enable("vue_ls")
vim.lsp.enable("clangd")
vim.lsp.enable("hls")
vim.lsp.enable("rust_analyzer")
vim.lsp.enable("pyright")
vim.diagnostic.config({ virtual_text = true })
