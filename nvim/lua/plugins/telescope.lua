return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    {
      "<leader>fp",
      function()
        require("telescope.builtin").find_files({ cwd = require("lazy.core.config").options.root })
      end,
      desc = "Find Plugin File",
    },
    -- Explicitly search from project root
    {
      "<leader>fR",
      function()
        require("telescope.builtin").find_files({ cwd = require("lazyvim.util").root() })
      end,
      desc = "Find Files (Root Dir)",
    },
    {
      "<leader>sR",
      function()
        require("telescope.builtin").live_grep({ cwd = require("lazyvim.util").root() })
      end,
      desc = "Grep (Root Dir)",
    },
  },
  opts = {
    defaults = {
      layout_strategy = "horizontal",
      layout_config = { prompt_position = "top" },
      sorting_strategy = "ascending",
      winblend = 0,
      -- Show full file paths
      path_display = { "truncate" },
      -- Start searching from git root or project root
      file_ignore_patterns = {
        "node_modules",
        ".git/",
        "dist/",
        "build/",
        "target/",
      },
    },
  },
}
