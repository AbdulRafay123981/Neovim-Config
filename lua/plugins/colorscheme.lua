return {
  "rebelot/kanagawa.nvim",
  config = function()
    require("kanagawa").setup({
      compile = false,
      undercurl = true,
      commentStyle = { italic = true },
      functionStyle = { bold = true, italic = true },
      keywordStyle = { bold = true },
      statementStyle = { bold = true },
      typeStyle = { italic = true },
      transparent = false, -- ❗ keep this false for partial transparency
      window_background_opacity = 0.0, -- 👈 adjust 0.0–1.0 (lower = more transparent)
      dimInactive = false,
      terminalColors = true,
      theme = "wave",
      background = {
        dark = "wave",
        light = "lotus",
      },
    })
    vim.cmd("colorscheme kanagawa")
  end,
}

