-- Pops up the available continuations after a prefix key; labels come from
-- each mapping's `desc`, groups are named here (Lean's in after/ftplugin/lean.lua).
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    spec = {
      { "<leader>b", group = "buffer" },
      { "<leader>c", group = "comment" },
      { "<leader>d", group = "diagnostics" },
      { "<leader>f", group = "find" },
      { "<leader>g", group = "git" },
      { "<leader>l", group = "lsp" },
      { "<leader>n", group = "nerdtree" },
      { "<leader>q", group = "quickfix" },
    },
  },
}
