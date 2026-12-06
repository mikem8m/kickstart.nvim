
vim.g.vimtex_view_method = 'zathura'
vim.g.vimtex_compiler_method = 'latexmk'
vim.g.vimtex_quickfix_mode = 0

vim.pack.add{
	{src = 'https://github.com/lervag/vimtex', version = vim.version.range '*'}
}

vim.api.nvim_create_autocmd('FileType', {
	pattern = 'tex',
	callback = function(event)
		local opts = { buffer = event.buf }
    vim.keymap.set('n', '<leader>lb', '<cmd>VimtexCompile<cr>', vim.tbl_extend('force', opts, { desc = '[L]aTeX [B]uild (Toggle)' }))
    vim.keymap.set('n', '<leader>lB', '<cmd>VimtexCompileSS<cr>', vim.tbl_extend('force', opts, { desc = '[L]aTeX [B]uild Single-Shot' }))
    vim.keymap.set('n', '<leader>lv', '<cmd>VimtexView<cr>', vim.tbl_extend('force', opts, { desc = '[L]aTeX [V]iew PDF' }))
  end,
})
