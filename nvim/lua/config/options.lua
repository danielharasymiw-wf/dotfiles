-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Auto-reload files when changed externally
vim.opt.autoread = true -- Enable auto-reading of files changed outside of vim

-- Set update time for faster detection of external changes (default is 4000ms)
vim.opt.updatetime = 300 -- 300ms = more responsive file watching
