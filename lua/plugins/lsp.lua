-- lua/plugins/lsp.lua
return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-nvim-lsp",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      -- Mason setup
      local mason_ok, mason = pcall(require, "mason")
      if mason_ok then mason.setup() end

      local mason_lsp_ok, mason_lspconfig = pcall(require, "mason-lspconfig")
      if mason_lsp_ok then
        mason_lspconfig.setup({
          ensure_installed = { "clangd", "pyright", "lua_ls" },
        })
      end

      -- on_attach keymaps
      local on_attach = function(_, bufnr)
        local opts = { noremap = true, silent = true, buffer = bufnr }
        local nmap = function(lhs, rhs) vim.keymap.set("n", lhs, rhs, opts) end

        -- LSP navigation
        nmap("gd", vim.lsp.buf.definition)
        nmap("gD", vim.lsp.buf.declaration)
        nmap("gr", vim.lsp.buf.references)
        nmap("gi", vim.lsp.buf.implementation)
        nmap("gt", vim.lsp.buf.type_definition)

        -- Docs
        nmap("K", vim.lsp.buf.hover)
        nmap("<C-k>", vim.lsp.buf.signature_help)

        -- Refactor
        nmap("<leader>rn", vim.lsp.buf.rename)
        nmap("<leader>ca", vim.lsp.buf.code_action)

        -- Diagnostics
        nmap("[d", vim.diagnostic.goto_prev)
        nmap("]d", vim.diagnostic.goto_next)
        nmap("<leader>e", vim.diagnostic.open_float)
        nmap("<leader>q", vim.diagnostic.setloclist)

        -- Formatting
        nmap("<leader>f", function() vim.lsp.buf.format({ async = true }) end)
      end

      -- nvim-cmp capabilities
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- -------------------
      -- Clangd for C/C++
      -- -------------------
      vim.lsp.config.clangd = {
        on_attach = on_attach,
        capabilities = capabilities,
        cmd = {
          vim.fn.stdpath("data") .. "/mason/bin/clangd",
          "--background-index",
          "--clang-tidy",
          "--completion-style=detailed",
          "--header-insertion=never",
          "--query-driver=C:/mingw64/bin/g++.exe", -- adjust if your path differs
          "--offset-encoding=utf-16",
        },
      }

      -- Python
      vim.lsp.config.pyright = { on_attach = on_attach, capabilities = capabilities }

      -- Lua
      vim.lsp.config.lua_ls = {
        on_attach = on_attach,
        capabilities = capabilities,
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true),
              checkThirdParty = false,
            },
            telemetry = { enable = false },
          },
        },
      }

      -- -------------------
      -- Auto-start LSPs based on filetype
      -- -------------------
      local lsp_autostart = {
        cpp = "clangd",
        c = "clangd",
        objc = "clangd",
        objcpp = "clangd",
        python = "pyright",
        lua = "lua_ls",
      }

      for ft, server in pairs(lsp_autostart) do
        vim.api.nvim_create_autocmd("FileType", {
          pattern = ft,
          callback = function()
            vim.lsp.start(vim.lsp.config[server])
          end,
        })
      end

      -- -------------------
      -- nvim-cmp setup
      -- -------------------
      local cmp_ok, cmp = pcall(require, "cmp")
      if not cmp_ok then return end
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
        mapping = cmp.mapping.preset.insert({
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<C-Space>"] = cmp.mapping.complete(),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
        }),
      })
    end,
  },
}
