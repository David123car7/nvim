return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      table.insert(opts.sections.lualine_x, 1, function()
        local names = {}
        for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do table.insert(names, c.name) end
        return #names > 0 and (" " .. table.concat(names, ", ")) or ""
      end)
    end,
  },
}
