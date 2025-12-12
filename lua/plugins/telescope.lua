
return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope-file-browser.nvim" },
  config = function()
    local fb_actions = require("telescope").extensions.file_browser.actions
    require("telescope").setup({
      extensions = {
        file_browser = {
          theme = "ivy",
          hijack_netrw = true,
          cwd_to_path = true,
          hidden = true,
          respect_gitignore = false,
          display_stat = false,
          grouped = true,
          mappings = {
            i = { ["<C-n>"] = fb_actions.create, ["<C-r>"] = fb_actions.rename, ["<C-x>"] = fb_actions.remove },
            n = { ["n"] = fb_actions.create, ["r"] = fb_actions.rename, ["d"] = fb_actions.remove }
          }
        }
      }
    })
    require("telescope").load_extension("file_browser")
  end
}
