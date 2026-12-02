local on_attach = require('utils.lsp').on_attach

vim.lsp.config('lua_ls', {
   on_attach = on_attach,
   settings = {
      Lua = {
         diagnostics = {
            global = { "vim"},
         },
         workspace = {
            library = {
               vim.fn.expand("$VIMRUNTIME/lua"),
               vim.fn.expand("$XDG_CONFIG_HOME") .. "/nvim/lua"
            }
         }
      }
   }
})

vim.lsp.enable('lua_ls')
