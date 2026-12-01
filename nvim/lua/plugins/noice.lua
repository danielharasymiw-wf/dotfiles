return {
  "folke/noice.nvim",
  opts = function(_, opts)
    -- Fix for Neovim 0.11+ fast event context errors
    -- Disable problematic features that cause E5560 errors
    opts.lsp = opts.lsp or {}
    opts.lsp.progress = {
      enabled = true,
      throttle = 1000 / 30, -- Throttle progress updates
    }
    
    -- Configure routes to avoid fast event issues
    opts.routes = opts.routes or {}
    table.insert(opts.routes, {
      filter = {
        event = "msg_show",
        any = {
          { find = "%d+L, %d+B" },
          { find = "; after #%d+" },
          { find = "; before #%d+" },
        },
      },
      view = "mini",
    })

    return opts
  end,
}

