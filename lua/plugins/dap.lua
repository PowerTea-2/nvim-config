-- ── Debugging (nvim-dap + dap-ui) ─────────────────────────────────────────────
-- Loaded on first <leader>d* key; dap-ui opens/closes with the session.

---@param method string
local function dap(method)
	return function()
		require("dap")[method]()
	end
end

return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			{ "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
		},
		keys = {
			{ "<leader>db", dap("toggle_breakpoint"), desc = "Toggle breakpoint" },
			{
				"<leader>dB",
				function()
					vim.ui.input({ prompt = "Breakpoint condition: " }, function(cond)
						if cond and cond ~= "" then
							require("dap").set_breakpoint(cond)
						end
					end)
				end,
				desc = "Conditional breakpoint",
			},
			{ "<leader>dc", dap("continue"), desc = "Start/Continue debug" },
			{ "<leader>di", dap("step_into"), desc = "Step into" },
			{ "<leader>do", dap("step_over"), desc = "Step over" },
			{ "<leader>dO", dap("step_out"), desc = "Step out" },
			{ "<leader>dl", dap("run_last"), desc = "Run last" },
			{ "<leader>dt", dap("terminate"), desc = "Terminate" },
			{
				"<leader>du",
				function()
					require("dapui").toggle()
				end,
				desc = "Toggle DAP UI",
			},
			{
				"<leader>de",
				function()
					require("dapui").eval()
				end,
				mode = { "n", "x" },
				desc = "Eval expression",
			},
		},
		config = function()
			local d, dapui = require("dap"), require("dapui")
			dapui.setup()

			d.listeners.after.event_initialized["dapui_config"] = dapui.open
			d.listeners.before.event_terminated["dapui_config"] = dapui.close
			d.listeners.before.event_exited["dapui_config"] = dapui.close

			for name, sign in pairs({
				DapBreakpoint = { "●", "DapBreakpoint" },
				DapBreakpointCondition = { "◆", "DapBreakpointCondition" },
				DapBreakpointRejected = { "○", "DapBreakpointRejected" },
				DapLogPoint = { "◆", "DapLogPoint" },
				DapStopped = { "→", "DapStopped", "DapStoppedLine" },
			}) do
				vim.fn.sign_define(name, { text = sign[1], texthl = sign[2], linehl = sign[3] or "", numhl = "" })
			end
		end,
	},
}
