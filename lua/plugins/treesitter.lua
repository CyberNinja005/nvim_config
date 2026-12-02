-- ================================================================================================
-- TITLE: nvim-treesitter
-- ABOUT: Treesitter configuration and abstraction for Neovim.
-- Links:
-- -> github: https://github.gxcom/nvim-treesitter/nvim-treesitter
-- ================================================================================================

return {
   "nvim-treesitter/nvim-treesitter",
   build = ":TSUpdate",
   event = { "BufReadPost", "BufNewFile" },
   lazy = false,
   config = function()
      require("nvim-treesitter").setup({
         -- language parsers that Must be installed
         ensure_installed = {
            "lua",
            "python",
            "bash",
            "typescript",
            "javascript",
            "html",
            "css",
            "json",
            "yaml",
            "go",
            "markdown",
            "dockerfile",
            "markdown_inline",
            "c",
            "cpp",
            "vue",
            "svelte",
            "cmake",
            "rust",
            "fish",
            "kitty",
            "toml",
         },
         auto_install = true, -- auto-install any other parsers on opening new file type
         sync_install = false,
         highlight = {
            enable = true,
            additional_vim_regex_highlighting = false,
         },
         indent = { enable = true },
         incremental_selection = {
            enable = true,
            keymaps = {
               init_selection = "<CR>",
               node_incremental = "<CR>",
               scopt_incremental = "<TAB>",
               node_decremental = "<S-TAB>",
            },
         },
      })
   end,
}
