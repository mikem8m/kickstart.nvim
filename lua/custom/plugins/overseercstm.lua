vim.pack.add{
	{src = 'https://github.com/stevearc/overseer.nvim', version = vim.version.range '*'},
}

require('overseer').setup({
	templates = { "builtin" , "user"},
	dap = true,
})


vim.keymap.set("n", "<leader>or", "<cmd>OverseerRun<cr>", {desc = "Overseer Run"})
vim.keymap.set("n", "<leader>ot", "<cmd>OverseerToggle<cr>", {desc = "Overseer Toggle"})
