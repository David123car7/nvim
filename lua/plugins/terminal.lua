return {
  {
    "akinsho/toggleterm.nvim",
    lazy = false, -- load at startup so the <C-t> open_mapping exists immediately
    opts = {
      size = 15,
      open_mapping = [[<C-t>]], -- Ctrl+t toggles the terminal
      direction = "horizontal",
    },
  },
}
