
return {
  "nvim-lualine/lualine.nvim",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    local function coc_status() return vim.fn["coc#status"]() end
    require("lualine").setup({
      options = { theme = "auto" },
      sections = { lualine_c = { "filename", coc_status }, lualine_x = { "encoding", "fileformat", "filetype" } }
    })
  end
}
