return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = false,
      },
      setup = {
        -- flutter-tools.nvim manages the dartls client. Returning true tells
        -- LazyVim/lspconfig to skip its own dartls setup, preventing a second
        -- client from attaching (which caused doubled references/code actions).
        dartls = function()
          return true
        end,
      },
    },
  },
}
