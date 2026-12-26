return {
  { -- Collection of various small independent plugins/modules
    --  Check out: https://github.com/echasnovski/mini.nvim
    "echasnovski/mini.nvim",
    config = function()
      -- Better Around/Inside textobjects
      require("mini.ai").setup({ n_lines = 500 })

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      require("mini.surround").setup()

      require("mini.notify").setup()

      require("mini.icons").setup()

      -- Simple and easy statusline.
      local statusline = require("mini.statusline")
      statusline.setup({
        content = {
          active = function()
            local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
            local filename = statusline.section_filename({ trunc_width = 140 })
            local is_oil = vim.bo.filetype == "oil"
            return statusline.combine_groups({
              { hl = mode_hl, strings = { mode } },
              is_oil and { hl = "MiniStatuslineOil", strings = { "O" } },
              "%<", -- Mark general truncate point
              { hl = "MiniStatuslineFilename", strings = { filename } },
            })
          end,
        },
        use_icons = true,
      })

      vim.api.nvim_set_hl(0, "MiniStatuslineOil", { fg = "#000000", bg = "#fabd2f", bold = true })
      vim.api.nvim_set_hl(0, "MiniStatuslineFilename", { link = "StatusLine" })
      vim.api.nvim_set_hl(0, "MiniStatuslineInactive", { link = "StatusLineNC" })
      vim.api.nvim_set_hl(0, "MsgArea", { bg = "#181825" })
    end,
  },
}
