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

 -- dap.defaults.fallback.terminal_win_cmd = "50vsplit new"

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

dap.listeners.before.event_terminated.dapui_config = function()
   dapui.close()
   dap.close()
   dap.disconnect()
   dap.terminate()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf) then
      local ft = vim.bo[buf].filetype
      local bt = vim.bo[buf].buftype
      local name = vim.api.nvim_buf_get_name(buf)

      if ft:match("^dapui_")
        or ft == "dap-repl"
        or name:match("dap%-terminal")
        or (bt == "terminal" and name:match("lldb"))
      then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end
  end
end

dap.listeners.before.event_exited.dapui_config = function()
   dapui.close()
   dap.close()
   dap.disconnect()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf) then
      local ft = vim.bo[buf].filetype
      local bt = vim.bo[buf].buftype
      local name = vim.api.nvim_buf_get_name(buf)

      if ft:match("^dapui_")
        or ft == "dap-repl"
        or name:match("dap%-terminal")
        or (bt == "terminal" and name:match("lldb"))
      then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end
  end
end

dap.listeners.before.attach.dapui_config = function()
   dapui.open()
end

dap.listeners.before.launch.dapui_config = function()
   dapui.open()
end
vim.keymap.set("n", "<leader>du", dapui.toggle, {desc = "Toggle Debug UI"})

vim.keymap.set("n", "<leader>dt", function()
  dap.terminate()
  dap.close()
  dap.disconnect()
  dapui.close()

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf) then
      local ft = vim.bo[buf].filetype
      local bt = vim.bo[buf].buftype
      local name = vim.api.nvim_buf_get_name(buf)

      if ft:match("^dapui_")
        or ft == "dap-repl"
        or name:match("dap%-terminal")
        or (bt == "terminal" and name:match("lldb"))
      then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end
  end
end, {desc = "Kill all DAP sessions"})
vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, {desc = "Create Breakpoint"})
vim.keymap.set("n", "<F5>", dap.continue, {desc = "Continue"})
vim.keymap.set("n", "<F10>", dap.step_over, {desc = "Step Over"})
vim.keymap.set("n", "<F11>", dap.step_into, {desc = "Step Into"})
vim.keymap.set("n", "<F12>", dap.step_out, {desc = "Step Out"})
