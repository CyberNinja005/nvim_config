-- ================================================================================================
-- TITLE: trouble.nvim
-- ABOUT: A pretty diagnostics, references, quickfix and location list viewer for
-- LINKS:
-- -> github: https://github.com/folke/trouble.nvim
-- ================================================================================================

return {
	"folke/trouble.nvim",
	opts = {}, -- for defalut options, refer to the configuration section for custom
	cmd = "Trouble",
	lazy = "true",
	keys = {
		{
			"<leader>xx",
			"<cmd>Trouble diagnostics toggle<CR>",
			desc = "Workspace Diagnostics (Trouble)",
		},
		{
			"<leader>xX",
			"<cmd>Trouble diagnostics toggle filter.buf=0<CR>",
			desc = "Buffer Diagnostics (Trouble)",
		},
		{
			"<leader>cs",
			"<cmd>Trouble lsp toggle focus=false<CR>",
			desc = "Symbols (Trouble)",
		},
		{
			"<leader>cl",
			"<cmd>Trouble lsp toggle focus=false win.position=right<CR>",
			desc = "LSP Definitions / references / ... (Trouble)",
		},
		{
			"<leader>xL",
			"<cmd>Trouble locList toggle<CR>",
			desc = "Location list (Trouble)",
		},
		{
			"<leader>xQ",
			"<cmd>Trouble qflist toggle<CR>",
			desc = "Quickfix List (Trouble)",
		},
	},
}
