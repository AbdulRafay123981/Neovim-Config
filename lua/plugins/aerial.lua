return {
  "stevearc/aerial.nvim",
  event = "VeryLazy",
  config = function()
	require("aerial").setup({
	  backends = { "treesitter", "lsp", "markdown" },
      layout = {
        default_direction = "prefer_right",
        placement = "edge",
        min_width = 30,
      },
      show_guides = true,
      filter_kind = false, -- show all symbol kinds
      manage_folds = true, -- integrate with folds
    })

    -- Optional: keybind to toggle
    vim.keymap.set("n", "<leader>a", "<cmd>AerialToggle!<CR>", { desc = "Toggle Aerial Outline" })
  end,
}
