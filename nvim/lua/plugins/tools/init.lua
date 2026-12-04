-- Tools
-- Terminal: toggleterm.nvim, toggled with <C-\> from normal or terminal mode

return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "TermExec" },
    opts = {
      size = 15,
      direction = "horizontal",
      open_mapping = false,
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      persist_size = true,
    },
  },
}
