return {
	"nvim-treesitter/nvim-treesitter-context",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	config = function()
		local tsc = require("treesitter-context")

		tsc.setup({
			enable = true,
			max_lines = 3,
			trim_scope = "outer",
			patterns = {
				default = {
					"class",
					"function",
					"method",
					"for",
					"while",
					"if",
					"switch",
					"case",
				},
			},
		})

		-- Create a command and keymap to toggle treesitter-context
		vim.api.nvim_create_user_command("TreesitterContextToggle", function()
			tsc.toggle()
		end, {})

		vim.keymap.set("n", "<leader>tc", "<cmd>TreesitterContextToggle<CR>", {
			silent = true,
			desc = "Toggle treesitter context",
		})
	end,
}
