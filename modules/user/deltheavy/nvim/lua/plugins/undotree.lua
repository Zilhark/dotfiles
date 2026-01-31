-- ~/.config/nvim/lua/plugins/undotree.lua
return {
	"mbbill/undotree",
	config = function()
		vim.keymap.set("n", "<leader>u", ":UndotreeToggle<CR>", { desc = "Toggle Undotree" })
	end,
}
