return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("DotfilesTreesitter", { clear = true }),
        callback = function(event)
          -- Use built-in syntax highlighting if the parser has not been installed.
          pcall(vim.treesitter.start, event.buf)
        end,
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("DotfilesLsp", { clear = true }),
        callback = function(event)
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method("textDocument/completion", event.buf) then
            vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
          end
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
            buffer = event.buf,
            desc = "Go to definition",
          })
        end,
      })

      local servers = {
        vtsls = "vtsls",
        eslint = "vscode-eslint-language-server",
        html = "vscode-html-language-server",
        cssls = "vscode-css-language-server",
        jsonls = "vscode-json-language-server",
        tailwindcss = "tailwindcss-language-server",
        astro = "astro-ls",
        yamlls = "yaml-language-server",
        lua_ls = "lua-language-server",
        basedpyright = "basedpyright-langserver",
        clangd = "clangd",
        rust_analyzer = "rust-analyzer",
      }
      for server, executable in pairs(servers) do
        if vim.fn.executable(executable) == 1 then
          vim.lsp.enable(server)
        end
      end
    end,
  },
  {
    "stevearc/conform.nvim",
    cmd = "ConformInfo",
    opts = {
      formatters_by_ft = {
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        html = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        lua = { "stylua" },
        python = { "black" },
        rust = { "rustfmt" },
        c = { "clang_format" },
        cpp = { "clang_format" },
      },
    },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true })
        end,
        desc = "Format buffer",
      },
    },
  },
}
