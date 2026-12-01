-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Auto-reload files when changed externally
vim.opt.autoread = true -- Enable auto-reading of files changed outside of vim

-- Set update time for faster detection of external changes (default is 4000ms)
vim.opt.updatetime = 300 -- 300ms = more responsive file watching

-- Configure LSP diagnostics display
vim.diagnostic.config({
  virtual_text = {
    -- Prefix diagnostic messages with icon
    prefix = "●",
    -- Limit the width of diagnostic messages to prevent off-screen text
    source = "if_many", -- Show source only if there are multiple sources
    -- Truncate messages that are too long
    format = function(diagnostic)
      local max_width = 80
      if #diagnostic.message > max_width then
        return diagnostic.message:sub(1, max_width) .. "..."
      end
      return diagnostic.message
    end,
  },
  -- Show diagnostics in floating window on cursor hold
  float = {
    source = true, -- Show source in floating window
    border = "rounded",
    header = "",
    prefix = "",
  },
  -- Update diagnostics in insert mode
  update_in_insert = false,
  -- Sort diagnostics by severity
  severity_sort = true,
})
