return {
  "ThePrimeagen/refactoring.nvim",
  dependencies = {
    "lewis6991/async.nvim",
  },
  event = "VeryLazy",
  config = function()
    require("refactoring").setup({
      -- Enable prompts for type information (useful for Go, Java, C/C++)
      prompt_func_return_type = {
        go = true,
        java = true,
        cpp = true,
        c = true,
      },
      prompt_func_param_type = {
        go = true,
        java = true,
        cpp = true,
        c = true,
      },
    })

    -- Refactoring keymaps using vim.ui.select picker
    vim.keymap.set({ "n", "x" }, "<leader>rr", function()
      require("refactoring").select_refactor()
    end, { desc = "Refactor: Select refactoring" })

    -- Extract function
    vim.keymap.set("x", "<leader>re", function()
      return require("refactoring").refactor("Extract Function")
    end, { expr = true, desc = "Refactor: Extract Function" })

    -- Extract function to file
    vim.keymap.set("x", "<leader>rf", function()
      return require("refactoring").refactor("Extract Function To File")
    end, { expr = true, desc = "Refactor: Extract Function To File" })

    -- Extract variable
    vim.keymap.set("x", "<leader>rv", function()
      return require("refactoring").refactor("Extract Variable")
    end, { expr = true, desc = "Refactor: Extract Variable" })

    -- Inline variable
    vim.keymap.set({ "n", "x" }, "<leader>ri", function()
      return require("refactoring").refactor("Inline Variable")
    end, { expr = true, desc = "Refactor: Inline Variable" })

    -- Inline function
    vim.keymap.set("n", "<leader>rI", function()
      return require("refactoring").refactor("Inline Function")
    end, { expr = true, desc = "Refactor: Inline Function" })

    -- Extract block
    vim.keymap.set("n", "<leader>rb", function()
      return require("refactoring").refactor("Extract Block")
    end, { expr = true, desc = "Refactor: Extract Block" })

    -- Extract block to file
    vim.keymap.set("n", "<leader>rbf", function()
      return require("refactoring").refactor("Extract Block To File")
    end, { expr = true, desc = "Refactor: Extract Block To File" })

    -- Debug: Print variable
    vim.keymap.set({ "x", "n" }, "<leader>rp", function()
      require("refactoring").debug.print_var()
    end, { desc = "Debug: Print variable" })

    -- Debug: Printf statement
    vim.keymap.set("n", "<leader>rP", function()
      require("refactoring").debug.printf({ below = false })
    end, { desc = "Debug: Printf statement" })

    -- Debug: Cleanup debug statements
    vim.keymap.set("n", "<leader>rc", function()
      require("refactoring").debug.cleanup({})
    end, { desc = "Debug: Cleanup debug statements" })
  end,
}

