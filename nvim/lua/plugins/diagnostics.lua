-- Diagnostics display, merged into LazyVim's own settings (signs use its icons).
return {
  "neovim/nvim-lspconfig",
  opts = {
    diagnostics = {
      virtual_text = {
        prefix = "●",
        source = "if_many",
        -- Keep long messages from running off screen; `gl` shows the full text.
        format = function(diagnostic)
          local max_width = 80
          if #diagnostic.message > max_width then
            return diagnostic.message:sub(1, max_width) .. "..."
          end
          return diagnostic.message
        end,
      },
      float = { source = true, border = "rounded", header = "", prefix = "" },
      update_in_insert = false,
      severity_sort = true,
    },
  },
}
