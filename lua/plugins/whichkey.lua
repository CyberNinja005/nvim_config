-- ================================================================================================
-- TITLE: which-key
-- ABOUT: Whichkey helps you remember your Neovim keymaps, by showing keybinds as you type.
-- LINKS:
-- -> github: https://github.com/folke/which-key.nvim
-- ================================================================================================

return {
   "folke/which-key.nvim",
   event = "VeryLazy",
   opts = {},
   keys = {
      {
         "<leader>?",
         function()
            require("which-key").show({ global = false })
         end,
         desc = "Buffer Local Keymaps (which-hey)",
      },
   },
}
