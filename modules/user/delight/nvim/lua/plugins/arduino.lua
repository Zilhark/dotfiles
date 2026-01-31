-- ~/.config/nvim/lua/plugins/arduino.lua
return {
	"stevearc/vim-arduino",
	ft = { "arduino" }, -- Load for .ino files
	config = function()
		-- Global config for vim-arduino
		vim.g.arduino_cmd = "arduino-cli" -- Use PATH-provided arduino-cli
		vim.g.arduino_board = "esp32:esp32:esp32" -- Default ESP32 Dev Module
		vim.g.arduino_args = "-v" -- Verbose output
		vim.g.arduino_use_slime = 0 -- Disable slime (tmux/screen)

		-- Keymaps
		vim.keymap.set("n", "<leader>ac", ":ArduinoVerify<CR>", { desc = "Compile ESP32 sketch" })
		vim.keymap.set("n", "<leader>au", ":ArduinoUpload<CR>", { desc = "Upload to ESP32" })
		vim.keymap.set("n", "<leader>ab", ":ArduinoChooseBoard<CR>", { desc = "Choose ESP32 board" })
		vim.keymap.set("n", "<leader>ap", ":ArduinoChoosePort<CR>", { desc = "Choose port" })
	end,
}
