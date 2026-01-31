-- ~/nixos-config/nvim/lua/plugins/conform.lua
return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	config = function()
		require("conform").setup({
			formatters_by_ft = {
				bash = { "shfmt" },
				python = { "black" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				zig = { "zigfmt" },
				nix = { "nixfmt" },
				javascript = { "prettierd" },
				typescript = { "prettierd" },
				markdown = { "prettierd" },
				lua = { "stylua" },
				go = { "goimports" },
			},
			format_on_save = {
				timeout_ms = 500,
				lsp_fallback = true,
			},
		})
		vim.api.nvim_create_user_command("Format", function()
			require("conform").format({ async = true, lsp_fallback = true })
		end, { desc = "Format buffer" })
	end,
	keys = {
		{
			"<leader>fm",
			"<cmd>lua require('conform').format({ async = true, lsp_fallback = true })<CR>",
			desc = "Format buffer",
		},
	},
}
