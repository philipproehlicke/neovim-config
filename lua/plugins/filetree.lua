return {
  {
    "stevearc/oil.nvim",
    opts = {
      view_options = {
        show_hidden = true,
      },
    },
    dependencies = { { "echasnovski/mini.icons", opts = {} } },
    lazy = false,
    config = function()
      require("oil").setup({
        view_options = {
          show_hidden = true,
          is_hidden_file = function(name, _)
            return vim.startswith(name, ".") or vim.endswith(name, "_templ.go")
          end,
          skip_file = function(name, _)
            return name == ".DS_Store"
          end,
          is_always_hidden = function(name, _)
            return name == ".DS_Store"
          end,
        },
      })
    end,
  },
}
