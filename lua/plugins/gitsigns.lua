-- Keep your <leader>h* hunk bindings alongside LazyVim's <leader>gh*
return {
  {
    "lewis6991/gitsigns.nvim",
    opts = function(_, opts)
      local orig = opts.on_attach
      opts.on_attach = function(bufnr)
        if orig then orig(bufnr) end
        local gs = require("gitsigns")
        local function m(lhs, rhs, desc) vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc }) end
        m("<leader>hp", gs.preview_hunk, "Preview hunk")
        m("<leader>hs", gs.stage_hunk, "Stage hunk")
        m("<leader>hr", gs.reset_hunk, "Reset hunk")
        m("<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
      end
    end,
  },
}
