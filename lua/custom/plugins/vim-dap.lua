 -- This is a custom config file for C development.
vim.pack.add{
	{src = 'https://github.com/mfussenegger/nvim-dap', version = vim.version.range '*'},
  'https://github.com/rcarriga/nvim-dap-ui',
  'https://github.com/nvim-neotest/nvim-nio',
 }

local dap = require('dap')
local dapui = require('dapui')

dapui.setup()

dap.set_log_level("TRACE")

dap.adapters.lldb = {
  type = "executable",
  command = vim.fn.exepath("lldb-dap"),
  args = {},
  name = "lldb",
 }

dap.configurations.c = {
  {
  name = "Launch with GCC build",
  type = "lldb",
  request = "launch",
  program = function()
   return vim.fn.expand("%:p:r")
  end,
  cwd = function()
   return vim.fn.expand("%:p:h")
  end,
  stopOnEntry = false,
  runInTerminal = true,
  preLaunchTask = "gcc/lldb build",
  },
 }

dap.listeners.before.attach.dapui_config = function()
   dapui.open()
end

dap.listeners.before.launch.dapui_config = function()
   dapui.open()
end
vim.keymap.set("n", "<leader>du", dapui.toggle, {desc = "Toggle Debug UI"})

vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, {desc = "Create Breakpoint"})
vim.keymap.set("n", "<F5>", dap.continue, {desc = "Continue"})
vim.keymap.set("n", "<F10>", dap.step_over, {desc = "Step Over"})
vim.keymap.set("n", "<F11>", dap.step_into, {desc = "Step Into"})
vim.keymap.set("n", "<F12>", dap.step_out, {desc = "Step Out"})
