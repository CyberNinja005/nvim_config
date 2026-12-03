local on_attach = require("utils.lsp").on_attach
local capabilites = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("lua_ls", {
	on_attach = on_attach,
	capabilites = capabilites,
	settings = {
		Lua = {
			diagnostics = {
				global = { "vim" },
			},
			workspace = {
				library = {
					vim.fn.expand("$VIMRUNTIME/lua"),
					vim.fn.expand("$XDG_CONFIG_HOME") .. "/nvim/lua",
				},
			},
		},
	},
})

local luacheck = require("efmls-configs.linters.luacheck")
local stylua = require("efmls-configs.formatters.stylua")

vim.lsp.config("efm", {
	on_attach = on_attach,
	capabilites = capabilites,
	filetypes = {
		"lua",
	},
	init_options = {
		documentFormatting = true,
		documentRangeFormatting = true,
		hover = true,
		documentSymbol = true,
		codeAction = true,
		completion = true,
	},
	settings = {
		languages = {
			lua = { luacheck, stylua },
		},
	},
})

vim.lsp.enable("efm")
vim.lsp.enable("lua_ls")
