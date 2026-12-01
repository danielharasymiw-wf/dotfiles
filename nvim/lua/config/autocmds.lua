-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- Auto-reload files when they change externally
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  pattern = "*",
  callback = function()
    if vim.fn.mode() ~= "c" then -- Don't reload in command mode
      vim.cmd("checktime")
    end
  end,
  desc = "Auto-reload files changed outside of vim",
})

-- Disable LSP formatting for Java — jdtls defaults to Eclipse/4-space style,
-- which conflicts with projects using Checkstyle with 2-space indentation.
vim.api.nvim_create_autocmd("LspAttach", {
  pattern = "*.java",
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "jdtls" then
      client.server_capabilities.documentFormattingProvider = false
      client.server_capabilities.documentRangeFormattingProvider = false
    end
  end,
})

-- Notify when a file is changed externally and reloaded
vim.api.nvim_create_autocmd("FileChangedShellPost", {
  pattern = "*",
  callback = function()
    vim.notify("File changed on disk. Buffer reloaded!", vim.log.levels.WARN)
  end,
  desc = "Notify when file is reloaded due to external change",
})

-- set up LSP diagnostic signs (vim.fn.sign_define removed in Neovim 0.12)
vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "\xef\x81\x97",
      [vim.diagnostic.severity.WARN] = "\xef\x81\xb1",
      [vim.diagnostic.severity.HINT] = "\xef\xa0\xb5",
      [vim.diagnostic.severity.INFO] = "\xef\x81\x9a",
    },
  },
})
