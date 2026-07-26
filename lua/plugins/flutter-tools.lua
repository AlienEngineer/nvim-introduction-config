return {
	"nvim-flutter/flutter-tools.nvim",
	lazy = false,
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"stevearc/dressing.nvim", -- optional for vim.ui.select
		"mfussenegger/nvim-dap", -- required for the `debugger` block below
	},
	config = function()
		require("flutter-tools").setup({
			-- Registers `dap.adapters.dart` so neotest's `strategy = "dap"`
			-- (<leader>td) can debug Dart/Flutter tests. Needs nvim-dap
			-- (lazyvim.plugins.extras.dap.core).
			debugger = {
				enabled = true,
				run_via_dap = true,
			},
			lsp = {
				settings = {
					showNamedArgumentLabels = false, -- hides "convert:" etc.
				},
			},
		})
		require("telescope").load_extension("flutter")
	end,
}
