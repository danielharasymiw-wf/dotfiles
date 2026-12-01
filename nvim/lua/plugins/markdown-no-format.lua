return {
  -- Remove Markdown from conform.nvim formatters so prettier and
  -- markdownlint-cli2 don't rewrap and re-align READMEs and Agents.md on save.
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.markdown = nil
      opts.formatters_by_ft["markdown.mdx"] = nil
      return opts
    end,
  },
}
