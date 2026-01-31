-- ~/nixos-config/modules/user/nvim/ginit.lua

-- Set GUI font to Fira Code Bold (matches your Ghostty/i3 setup)
vim.o.guifont = "Fira Code:h12:b" -- Family:Size:Bold (h12 = 12pt, b = Bold)

-- Disable GUI-specific features you might not want
vim.g.neovide_transparency = 0 -- Fully opaque window (optional, for Neovide; ignored by nvim-qt)
vim.o.linespace = 0 -- No extra spacing between lines

-- Window size adjustments (optional)
vim.o.lines = 40 -- Height in lines
vim.o.columns = 100 -- Width in columns

-- Key mappings specific to GUI (optional)
vim.api.nvim_set_keymap(
	"n",
	"<F11>",
	":call GuiWindowFullScreen(!g:GuiWindowFullScreen)<CR>",
	{ noremap = true, silent = true }
)

-- Load the main init.lua for shared config
vim.cmd("runtime init.lua")
