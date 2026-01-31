-- ~/.config/nvim/lua/plugins/harper-ls.lua
return {
	"neovim/nvim-lspconfig",
	config = function()
		require("lspconfig").harper_ls.setup({
			settings = {
				["harper-ls"] = {
					linters = { spelling = true },
				},
			},
		})
	end,
}
