-- ~/nixos-config/nvim/lua/plugins/gitsigns.lua
return {
  "lewis6991/gitsigns.nvim",
  config = function()
    require("gitsigns").setup {
      signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
      },
    }
  end,
  keys = {
    { "<leader>gb", ":Gitsigns blame_line<CR>", desc = "Blame line" },
    { "<leader>gd", ":Gitsigns diffthis<CR>", desc = "Diff this" },
    { "<leader>gs", ":Gitsigns stage_hunk<CR>", desc = "Stage hunk" },
  },
}
