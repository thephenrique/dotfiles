local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		xml = { "xmlformatter" },

		javascript = { "biome", "oxfmt", "prettier", stop_after_first = true },
		javascriptreact = { "biome", "oxfmt", "prettier", stop_after_first = true },
		typescript = { "biome", "oxfmt", "prettier", stop_after_first = true },
		typescriptreact = { "biome", "oxfmt", "prettier", stop_after_first = true },
		css = { "biome", "prettier", stop_after_first = true },
		html = { "prettier", stop_after_first = true },
		json = { "biome", "prettier", stop_after_first = true },
		jsonc = { "biome", "prettier", stop_after_first = true },
		yaml = { "prettier", stop_after_first = true },
		graphql = { "prettier", stop_after_first = true },
		markdown = { "oxfmt", "prettier", "oxfmt_default_markdown", stop_after_first = true },
	},
	formatters = {
		shfmt = {
			prepend_args = { "-i", "2", "-ci", "-bn" },
		},
		biome = {
			condition = function(_, ctx)
				return vim.fs.find({ "biome.json", "biome.jsonc" }, { path = ctx.filename, upward = true })[1] ~= nil
			end,
		},
		oxfmt = {
			condition = function(_, ctx)
				return vim.fs.find({ ".oxfmtrc.json", "oxfmt.json" }, { path = ctx.filename, upward = true })[1] ~= nil
			end,
		},
		prettier = {
			condition = function(_, ctx)
				return vim.fs.find({
					".prettierrc",
					".prettierrc.json",
					".prettierrc.js",
					".prettierrc.cjs",
					".prettierrc.yaml",
					".prettierrc.yml",
					"prettier.config.js",
					"prettier.config.cjs",
					".prettierrc.toml",
				}, { path = ctx.filename, upward = true })[1] ~= nil
			end,
		},
		-- Fallback to format Markdown with oxfmt and default configs.
		oxfmt_default_markdown = {
			inherit = "oxfmt",
			condition = function()
				return true
			end,
		},
	},
	format_on_save = {
		timeout_ms = 2000,
		lsp_format = "fallback",
	},
})
