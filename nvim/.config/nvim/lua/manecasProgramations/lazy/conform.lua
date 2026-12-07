return {
	"stevearc/conform.nvim",
	config = function()
		local util = require("conform.util")
		local js_formatters = { "vp_fmt", "prettier", stop_after_first = true }

		require("conform").setup({
			format_on_save = {
				timeout_ms = 3000,
			},
			formatters_by_ft = {
				c = { "clang-format" },
				lua = { "stylua" },
				go = { "gofmt" },
				javascript = js_formatters,
				javascriptreact = js_formatters,
				typescript = js_formatters,
				typescriptreact = js_formatters,
				json = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				rust = { "rustfmt" },
			},
			formatters = {
				vp_fmt = {
					command = util.from_node_modules("vp"),
					args = { "fmt", "--stdin-filepath", "$FILENAME" },
					stdin = true,
					cwd = util.root_file({ "vite.config.ts" }),
					condition = function(_, ctx)
						local root = vim.fs.root(ctx.filename, "vite.config.ts")
						return root ~= nil and vim.fn.executable(root .. "/node_modules/.bin/vp") == 1
					end,
				},
				["clang-format"] = {
					prepend_args = { "-style=file", "-fallback-style=LLVM" },
				},
			},
		})

		vim.keymap.set("n", "<leader>f", function()
			require("conform").format({ bufnr = 0 })
		end)
	end,
}
