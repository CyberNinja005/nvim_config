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

-- Lua
local luacheck = require("efmls-configs.linters.luacheck")
local stylua = require("efmls-configs.formatters.stylua")
-- C++
local clang_tidy = require("efmls-configs.linters.clang_tidy")
local clang_format = require("efmls-configs.formatters.clang_format")
-- Rust
local rustfmt = require("efmls-configs.formatters.rustfmt")

vim.lsp.config("efm", {
	on_attach = on_attach,
	capabilites = capabilites,
	filetypes = {
		"lua",
		"cpp",
		"rust",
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
			cpp = { clang_tidy, clang_format },
			rust = { rustfmt },
		},
	},
})

vim.lsp.config("clangd", {
	on_attach = on_attach,
	capabilites = capabilites,
	cmd = {
		"clangd",
		"--offset-encoding=utf-16",
	},
	filetypes = { "c", "cpp" },
})

vim.lsp.config("rust-analyzer", {
	on_attach = on_attach,
	capabilites = capabilites,
})

vim.lsp.enable("clangd")
vim.lsp.enable("efm")
vim.lsp.enable("lua_ls")
vim.lsp.enable("rust-analyzer")
