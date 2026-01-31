-- ~/nixos-config/nvim/lua/plugins/typescript-tools.lua
return {
  "pmizio/typescript-tools.nvim",
  dependencies = { "neovim/nvim-lspconfig" },
  config = function()
    require("typescript-tools").setup {
      settings = {
        separate_diagnostic_server = true,
        publish_diagnostic_on = "insert_leave",
        expose_as_code_action = "all",
        tsserver_max_memory = "auto",
      },
    }
  end,
  keys = {
    { "<leader>oi", "<cmd>TSToolsOrganizeImports<CR>", desc = "Organize Imports" },
    { "<leader>fa", "<cmd>TSToolsFixAll<CR>", desc = "Fix All" },
  },
}
