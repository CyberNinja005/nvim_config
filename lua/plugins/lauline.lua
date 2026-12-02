-- ================================================================================================
-- TITLE: lualine.nvim
-- ABOUT: A blazing fast and easy to configure Neovim statusline
-- LINKS:
-- -> github: https://github.com/nvim-lualine/lualine.nvim
-- ================================================================================================

return {
   "nvim-lualine/lualine.nvim",
   config = function()
      require("lualine").setup({
         options = {
            theme = "horizon",
            icons_enabled = true,
         },
      })
   end,
   dependencies = { "nvim-tree/nvim-web-devicons" },
}
