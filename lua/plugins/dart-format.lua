return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters = opts.formatters or {}
      opts.formatters.dart_format = vim.tbl_deep_extend("force", opts.formatters.dart_format or {}, {
        args = { "format", "-l", "120", "$FILENAME" },
      })
    end,
  },
}
