return {
  -- Remove Java from conform.nvim formatters so google-java-format doesn't
  -- reformat files. Projects with Checkstyle enforce their own style.
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.java = nil
      return opts
    end,
  },
}
