return {
	name = "gcc/lldb build",
	builder = function()
		local file = vim.fn.expand("%:p")
		local outfile = vim.fn.expand("%:p:r")
		return {
				cmd = { "gcc" },
				args = { "-g", "-Wall", file, "-o", outfile },
				strategy = "jobstart",
				components = {
					{ "on_output_quickfix", open = true },
					"default",
				},
			}
	end,
	condition = {
		filetype = { "c" },
	},
}
