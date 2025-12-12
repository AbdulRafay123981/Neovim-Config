
return {
  "akinsho/bufferline.nvim",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers",
        diagnostics = "coc",
        separator_style = "slant",
        show_buffer_close_icons = true,
        show_close_icon = false,
        offsets = { { filetype = "NvimTree", text = "File Explorer", highlight = "Directory", separator = true } }
      }
    })
  end
}
