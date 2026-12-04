-- Navigation plugins
-- File tree: neo-tree, toggled with <leader>e

return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      close_if_last_window = true,
      -- the phone has little RAM to spare: no file watcher, no git status calls
      enable_git_status = false,
      enable_diagnostics = true,
      event_handlers = {
        {
          event = "file_opened",
          handler = function() require("neo-tree").close_all() end,
        },
      },
      filesystem = {
        use_libuv_file_watcher = false,
        follow_current_file = { enabled = true, leave_dirs_open = true },
        filtered_items = {
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
      window = {
        width = 28,
        mappings = {
          ["<space>"] = "none",
          ["l"] = "open",
          ["h"] = "close_node",
        },
      },
    },
  },
}
