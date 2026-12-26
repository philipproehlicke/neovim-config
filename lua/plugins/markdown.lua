return {
  {
    "OXY2DEV/markview.nvim",
    lazy = false,
    opts = {
      preview = {
        filetypes = { "markdown", "codecompanion" },
        ignore_buftypes = {},
      },
      experimental = {
        check_rtp = false, -- disables the runtime path check entirely
      },
    },
  },
}
