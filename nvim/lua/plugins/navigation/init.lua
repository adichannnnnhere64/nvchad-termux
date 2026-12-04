-- Navigation plugins
-- File explorer: oil.nvim, replacing the NvimTree-based <leader>e

return {
  {
    "stevearc/oil.nvim",
    cmd = { "Oil" },
    opts = {
      view_options = {
        show_hidden = true,
      },
      -- keep the float tidy when used as the <leader>e explorer
      float = {
        padding = 2,
        max_width = 0.85,
        max_height = 0.85,
        border = "rounded",
      },
    },
  },
}
