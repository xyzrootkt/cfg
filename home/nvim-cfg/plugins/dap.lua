local map = vim.keymap.set
local dap, dapui = require("dap"), require("dapui")

dap.adapters.lldb = { type = "executable", command = "lldb-dap", name = "lldb" }
local pick_exe = function()
	return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
end
local lldb_cfgs = {
	{
		name = "Launch",
		type = "lldb",
		request = "launch",
		program = pick_exe,
		cwd = "${workspaceFolder}",
		stopOnEntry = false,
	},
	{
		name = "Attach QEMU gdbstub :1234",
		type = "lldb",
		request = "attach",
		program = pick_exe,
		attachCommands = { "gdb-remote localhost:1234" },
	},
}
for _, ft in ipairs({ "c", "cpp", "rust", "zig" }) do
	dap.configurations[ft] = lldb_cfgs
end

dapui.setup()
require("nvim-dap-virtual-text").setup({})
dap.listeners.after.event_initialized.dapui = function()
	dapui.open()
end
dap.listeners.before.event_terminated.dapui = function()
	dapui.close()
end
dap.listeners.before.event_exited.dapui = function()
	dapui.close()
end
vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
vim.fn.sign_define("DapStopped", { text = "", texthl = "DiagnosticWarn", linehl = "Visual" })

map("n", "<F5>", dap.continue, { desc = "Debug: continue" })
map("n", "<F10>", dap.step_over, { desc = "Debug: step over" })
map("n", "<F11>", dap.step_into, { desc = "Debug: step into" })
map("n", "<F12>", dap.step_out, { desc = "Debug: step out" })
map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Breakpoint" })
map("n", "<leader>dB", function()
	dap.set_breakpoint(vim.fn.input("Condition: "))
end, { desc = "Conditional breakpoint" })
map("n", "<leader>dr", dap.repl.open, { desc = "REPL" })
map("n", "<leader>du", dapui.toggle, { desc = "Debug UI" })
map("n", "<leader>dt", dap.terminate, { desc = "Terminate" })
map("n", "<leader>dl", dap.run_last, { desc = "Run last" })
map("n", "<leader>dC", dap.run_to_cursor, { desc = "Run to cursor" })
map({ "n", "v" }, "<leader>de", dapui.eval, { desc = "Eval" })
