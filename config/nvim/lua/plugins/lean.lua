return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    -- lean.nvim has no setup(); it reads vim.g.lean_config, which must be set before it loads.
    -- It enables the `leanls` server itself; the shared LSP maps come from the
    -- LspAttach autocmd in lsp.lua. Lean keymaps live in after/ftplugin/lean.lua.
    init = function()
      local placement = require("config.lean-infoview")
      vim.g.lean_config = {
        mappings = false,
        infoview = { width = placement.WIDTH, height = placement.HEIGHT },
      }
    end,
    config = function()
      vim.api.nvim_create_autocmd("VimResized", {
        group = vim.api.nvim_create_augroup("lean_infoview_placement", { clear = true }),
        callback = function()
          require("config.lean-infoview").auto()
        end,
      })
    end,
  },
}
