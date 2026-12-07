return {
  "neovim/nvim-lspconfig",
  dependencies = { "hrsh7th/cmp-nvim-lsp" },
  config = function()
    -- Buffer-local LSP maps for every server, including ones enabled by other
    -- plugins (e.g. lean.nvim's `leanls`).
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp_maps", { clear = true }),
      callback = function(args)
        local bufnr = args.buf
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map("n", "<C-]>", vim.lsp.buf.definition, "definition")
        -- Keep a filetype plugin's own K (lean.nvim's interactive hover).
        if vim.fn.maparg("K", "n", false, true).buffer ~= 1 then
          map("n", "K", vim.lsp.buf.hover, "hover")
        end

        map("n", "<leader>lD", vim.lsp.buf.implementation, "implementation")
        map("n", "<leader>lt", vim.lsp.buf.type_definition, "type definition")
        map("n", "<leader>lx", "<cmd>Telescope lsp_references<CR>", "references")
        map("n", "<leader>ls", vim.lsp.buf.document_symbol, "document symbol")
        map("n", "<leader>lw", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", "workspace symbol")
        map("n", "<leader>ld", vim.lsp.buf.declaration, "declaration")
        map("n", "<leader>la", vim.lsp.buf.code_action, "action")
        map("n", "<leader>lr", vim.lsp.buf.rename, "rename")
        map("n", "<leader>lf", vim.lsp.buf.format, "format")
        map("n", "<leader>le", vim.diagnostic.open_float, "line diagnostic")

        map("n", "d[", vim.diagnostic.goto_prev, "previous error")
        map("n", "d]", vim.diagnostic.goto_next, "next error")
        map("n", "<leader>df", vim.diagnostic.setloclist, "quickfix")

        if client.name == "rust_analyzer" then
          vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
        end
      end,
    })

    local capabilities = vim.lsp.protocol.make_client_capabilities()
    capabilities.textDocument.completion.completionItem.snippetSupport = true
    capabilities.textDocument.completion.completionItem.resolveSupport = {
      properties = {
        "documentation",
        "detail",
        "additionalTextEdits",
      },
    }
    capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)
    vim.lsp.config("*", { capabilities = capabilities })

    vim.lsp.config("rust_analyzer", {
      settings = {
        ["rust-analyzer"] = {
          experimental = {
            procAttrMacros = true,
          },
          check = {
            command = "clippy",
          },
        },
      },
    })
    vim.lsp.enable("rust_analyzer")

    -- To add another language server: vim.lsp.config("<name>", {...}); vim.lsp.enable("<name>")

    vim.diagnostic.config({
      virtual_text = { spacing = 4 },
      signs = true,
      update_in_insert = true,
    })
  end,
}
