-- ~/.config/nvim/lua/plugins/treesitter.lua
return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate", -- Only run manually if needed
	config = function()
		require("nvim-treesitter.configs").setup({
			ensure_installed = {}, -- Don’t auto-install; rely on Nix
			sync_install = false,
			auto_install = false, -- Disable auto-download
			highlight = { enable = true },
			indent = { enable = true },
		})
	end,
}
