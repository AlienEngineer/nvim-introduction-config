-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.api.nvim_set_keymap("i", "jk", "<Esc>", { noremap = false })

vim.keymap.set("n", "<leader>ih", function()
	vim.lsp.inlay_hint.enable(false)
end, { desc = "Toggle inlay hints" })

vim.keymap.set("n", "<leader>fc", function()
	require("telescope").extensions.flutter.commands()
end, { desc = "Flutter Commands" })

-- Code action (mirrors <leader>ca)
vim.keymap.set({ "n", "v" }, "<leader>a", vim.lsp.buf.code_action, { desc = "Code Action" })

-- Rename buffer "Delete" actions to "Close" (file is NOT deleted from disk)
vim.keymap.set("n", "<leader>bd", function()
	Snacks.bufdelete()
end, { desc = "Close Buffer" })
vim.keymap.set("n", "<leader>bD", function()
	Snacks.bufdelete({ force = true })
end, { desc = "Close Buffer + Window" })
vim.keymap.set("n", "<leader>bo", function()
	Snacks.bufdelete.other()
end, { desc = "Close Other Buffers" })

-- Disable arrow keys in normal mode with hints
vim.keymap.set("n", "<Up>", function() end, { noremap = true })
vim.keymap.set("n", "<Down>", function() end, { noremap = true })
vim.keymap.set("n", "<Left>", function() end, { noremap = true })
vim.keymap.set("n", "<Right>", function() end, { noremap = true })

-- Delete (d/D) goes to black hole register so it doesn't overwrite the yank.
-- Covers diq, dd, dw, etc. (c and x still use the normal register.)
-- vim.keymap.set({ "n", "x" }, "d", [["_d]], { desc = "Delete (keep yank)" })
-- vim.keymap.set({ "n", "x" }, "D", [["_D]], { desc = "Delete to EOL (keep yank)" })

-- Visual-mode paste over a selection without clobbering the yank register
vim.keymap.set("x", "p", [["_dP]], { desc = "Paste (keep yank)" })

-- Remap move lines up/down
vim.keymap.set("n", "<C-M-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
vim.keymap.set("n", "<C-M-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
vim.keymap.set("i", "<C-M-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
vim.keymap.set("i", "<C-M-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
vim.keymap.set("v", "<C-M-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
vim.keymap.set("v", "<C-M-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- Map keys for makefile operations
vim.keymap.set(
	{ "n", "v" },
	"<leader>mo",
	":MakeitOpen<cr>",
	{ desc = "Shows all the options defined in your Makefile." }
)
vim.keymap.set(
	{ "n", "v" },
	"<leader>mr",
	":MakeitToggleResults<cr>",
	{ desc = "Open or close the results of running your makefile." }
)
vim.keymap.set({ "n", "v" }, "<leader>mR", ":MakeitRedo<cr>", { desc = "Redo the last selected option." })
