return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "roslyn-language-server", "netcoredbg", "csharpier" } },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ["*"] = {
          keys = {
            -- Your old bindings, on top of LazyVim's (gd, gr, gI, gy, <leader>ca, <leader>cr, <leader>cd)
            { "gi", vim.lsp.buf.implementation, desc = "Go to implementation" },
            { "gD", vim.lsp.buf.declaration, desc = "Go to declaration" },
            { "<leader>rn", vim.lsp.buf.rename, desc = "Rename symbol" },
          },
        },
        clangd = {
          cmd = { "clangd", "--background-index", "--clang-tidy", "--fallback-style=llvm" },
        },
      },
    },
  },
}
