return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({})

      local ensure_installed = {
        "bash",
        "c",
        "go",
        "html",
        "lua",
        "markdown",
        "markdown_inline",
        "vim",
        "vimdoc",
      }

      require("nvim-treesitter").install(ensure_installed)

      -- main branch has no "highlight.enable"/"auto_install" modules anymore;
      -- you attach treesitter yourself per filetype
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang then
            return
          end

          -- auto-install missing parsers on the fly
          if not vim.tbl_contains(require("nvim-treesitter.config").get_available(), lang) then
            return
          end

          local installed = require("nvim-treesitter.config").get_installed("parsers")
          if not vim.tbl_contains(installed, lang) then
            require("nvim-treesitter").install(lang):await(function()
              vim.treesitter.start(args.buf, lang)
            end)
            return
          end

          vim.treesitter.start(args.buf, lang)
          vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
