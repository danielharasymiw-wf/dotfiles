return {
  "xTacobaco/cursor-agent.nvim",
  event = "VeryLazy", -- Load the plugin after startup
  config = function()
    -- Using <leader>C prefix (capital C for Cursor Agent) to avoid conflicts
    vim.keymap.set("n", "<leader>Ct", ":CursorAgent<CR>", { desc = "Cursor Agent: Toggle" })
    vim.keymap.set("v", "<leader>Cs", ":CursorAgentSelection<CR>", { desc = "Cursor Agent: Send selection" })
    vim.keymap.set("n", "<leader>Cb", ":CursorAgentBuffer<CR>", { desc = "Cursor Agent: Send buffer" })
  end,
}

