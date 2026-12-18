-- Shows the method signature (overloads + current parameter) while typing inside ()
return {
  {
    "ray-x/lsp_signature.nvim",
    event = "LspAttach",
    opts = {
      hint_enable = false, -- no virtual-text hint, only the floating window
      floating_window = true,
      handler_opts = { border = "rounded" },
      toggle_key = "<C-k>", -- insert mode: toggle the signature window
      select_signature_key = "<C-n>", -- insert mode: cycle through overloads
    },
  },
}
