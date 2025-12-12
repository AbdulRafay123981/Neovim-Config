
return {
  "nvim-tree/nvim-tree.lua",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    require("nvim-tree").setup({
      view = { width = 35, side = "left" },
      renderer = {
        root_folder_label = false,
        highlight_git = true,
        icons = {
          glyphs = {
            default = "",
            symlink = "",
            folder = { arrow_open = "", arrow_closed = "", default = "", open = "" },
            git = { unstaged = "✗", staged = "✓", unmerged = "", renamed = "➜", deleted = "", untracked = "★" }
          }
        }
      },
      update_focused_file = { enable = true, update_cwd = true },
      diagnostics = { enable = true, show_on_dirs = true },
      git = { enable = true, ignore = false, show_on_dirs = true }
    })
  end
}
