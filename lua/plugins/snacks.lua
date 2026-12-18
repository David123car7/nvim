return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          files = { exclude = { "bin", "obj" } },
          grep = { exclude = { "bin", "obj" } },
        },
      },
    },
    keys = {
      { "<leader>fg", function() Snacks.picker.grep() end, desc = "Find in Files" },
    },
  },
}
