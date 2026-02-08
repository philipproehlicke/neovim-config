return {
  {
    "sirtaj/vim-openscad",
    ft = "openscad", -- load only for .scad files
    config = function()
      -- Optional: define a group for OpenSCAD-specific commands
      local scad_grp = vim.api.nvim_create_augroup("OpenSCAD", {})

      -- Auto-export shortcut (you can change this to STL, PNG, etc.)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "openscad",
        group = scad_grp,
        callback = function()
          -- <leader>r to export the current file as STL
          vim.keymap.set("n", "<leader>r", function()
            local file = vim.fn.expand("%:p")
            local out = vim.fn.expand("%:p:r") .. ".stl"
            vim.cmd("!openscad -o " .. vim.fn.shellescape(out) .. " " .. vim.fn.shellescape(file))
            print("Exported to " .. out)
          end, { buffer = true, desc = "Render OpenSCAD to STL" })

          -- <leader>p → Open preview in OpenSCAD GUI
          vim.keymap.set("n", "<leader>p", function()
            local file = vim.fn.expand("%:p")
            vim.fn.jobstart({ "open", "-a", "OpenSCAD-2021.01.app", file }, { detach = true })
            print("👀 Opened preview in OpenSCAD")
          end, { buffer = true, desc = "Preview in OpenSCAD GUI" })
        end,
      })
    end,
  },
}
