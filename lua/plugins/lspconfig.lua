return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    lazy = false,
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      { "j-hui/fidget.nvim", opts = {} },
      "hrsh7th/cmp-nvim-lsp",
      {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
          library = {
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          },
          lsp = {
            enabled = false, -- prevent lazydev from configuring lua_ls
          },
        },
      },
    },

    config = function()
      ---------------------------------------------------------------------------
      -- LspAttach keymaps & features
      ---------------------------------------------------------------------------
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc, mode)
            mode = mode or "n"
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end

          map("gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")
          map("gr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")
          map("gI", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")
          map("<leader>D", require("telescope.builtin").lsp_type_definitions, "Type [D]efinition")
          map(
            "<leader>ds",
            require("telescope.builtin").lsp_document_symbols,
            "[D]ocument [S]ymbols"
          )
          map(
            "<leader>ws",
            require("telescope.builtin").lsp_dynamic_workspace_symbols,
            "[W]orkspace [S]ymbols"
          )
          map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")

          map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction", { "n", "x" })
          map("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

          local client = vim.lsp.get_client_by_id(event.data.client_id)

          if
            client
            and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight)
          then
            local group = vim.api.nvim_create_augroup("kickstart-lsp-highlight", { clear = false })

            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
              buffer = event.buf,
              group = group,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
              buffer = event.buf,
              group = group,
              callback = vim.lsp.buf.clear_references,
            })
          end

          if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
            map("<leader>th", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
            end, "[T]oggle Inlay [H]ints")
          end
        end,
      })

      ---------------------------------------------------------------------------
      -- Capabilities
      ---------------------------------------------------------------------------
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities =
        vim.tbl_deep_extend("force", capabilities, require("cmp_nvim_lsp").default_capabilities())

      ---------------------------------------------------------------------------
      -- Server configs
      ---------------------------------------------------------------------------
      local servers = {
        lua_ls = {
          settings = {
            Lua = {
              workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
              },
              format = {
                enable = true,
                defaultConfig = {
                  indent_style = "space",
                  indent_size = "2",
                  tab_width = "2",
                  max_line_length = "120",
                  trailing_table_separator = "smart",
                },
              },
            },
          },
        },

        tailwindcss = {
          filetypes = {
            "html",
            "templ",
            "javascript",
            "typescript",
            "react",
            "svelte",
            "vue",
            "astro",
          },
          init_options = {
            userLanguages = {
              templ = "html",
            },
          },
          settings = {
            tailwindCSS = {
              experimental = {
                classRegex = {
                  'class\\s*=\\s*{?\\s*"([^"]*)"?',
                  "class\\s*=\\s*{?\\s*'([^']*)'?",
                  "class\\s*=\\s*{?\\s*`([^`]*)`?",
                },
              },
            },
          },
        },

        clangd = {
          cmd = {
            "clangd",
            "--background-index",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "-j=4", -- limit indexing threads, UE's header count is huge
          },
        },
      }

      ---------------------------------------------------------------------------
      -- Mason
      ---------------------------------------------------------------------------
      local ensure_installed = vim.tbl_keys(servers)
      -- delve (Go debugger for nvim-dap-go) is installed through Mason as well
      table.insert(ensure_installed, "delve")

      require("mason").setup()
      require("mason-tool-installer").setup({
        ensure_installed = ensure_installed,
      })

      require("mason-lspconfig").setup({
        automatic_installation = false,
        automatic_enable = true,
      })

      ---------------------------------------------------------------------------
      -- Neovim 0.11 LSP setup
      ---------------------------------------------------------------------------
      for server, config in pairs(servers) do
        config.capabilities =
          vim.tbl_deep_extend("force", {}, capabilities, config.capabilities or {})

        vim.lsp.config(server, config)
        vim.lsp.enable(server)
      end
    end,
  },
}
