-- ~/nixos-config/nvim/lua/plugins/telescope.lua
return {
	"nvim-telescope/telescope.nvim",
	tag = "0.1.5",
	--dependencies = { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	config = function()
		require("telescope").setup({
			defaults = {
				layout_strategy = "horizontal",
				layout_config = { prompt_position = "top" },
				sorting_strategy = "ascending",
			},
			extensions = {
				fzf = {
					fuzzy = true,
					override_generic_sorter = true,
					override_file_sorter = true,
					case_mode = "smart_case",
				},
			},
		})
		--require("telescope").load_extension("fzf")
	end,
	keys = {
		{ "<leader>ff", ":Telescope find_files<CR>", desc = "Find files" },
		{ "<leader>fg", ":Telescope live_grep<CR>", desc = "Live grep" },
		{ "<leader>fb", ":Telescope buffers<CR>", desc = "List buffers" },
		{ "<leader>fh", ":Telescope help_tags<CR>", desc = "Help tags" },
	},
}
