-- LazyVim already binds <leader>xx / xX / xL / xQ; these are your extras
return {
  {
    "folke/trouble.nvim",
    keys = {
      { "<leader>xr", "<cmd>Trouble lsp_references toggle<cr>", desc = "References panel" },
      { "<leader>xs", "<cmd>Trouble symbols toggle<cr>", desc = "Symbols panel" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
    },
  },
}
