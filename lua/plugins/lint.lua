return {
  {
    "mfussenegger/nvim-lint",
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        yaml = { "actionlint" },
      }

      -- Automatically lint on cursor idle in normal mode
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave", "CursorHold" }, {
        callback = function()
          local file_path = vim.fn.expand("%:p") -- Get the full file path

          if file_path:find("/.github/") then
            lint.try_lint()
          end
        end,
      })

      -- Show linting errors using Neovim's diagnostic system
      -- (nvim-lint publishes diagnostics itself; no manual wiring needed)
    end,
  },
}
