return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			desc = "[F]ormat buffer",
		},
	},
	opts = {
		notify_on_error = false,
		format_on_save = { timeout_ms = 3000, lsp_format = "fallback" },
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "ruff_organize_imports", "ruff_format" },
			php = { "pint" },
			sql = { "sql_formatter" },
			javascript = { "prettierd", "prettier", stop_after_first = true },
			java = { "google-java-format" },
		},
		formatters = {
			-- AOSP style = 4-space indents, matching the rest of this config
			["google-java-format"] = { args = { "--aosp", "-" }, timeout_ms = 5000 },
		},
	},
}
