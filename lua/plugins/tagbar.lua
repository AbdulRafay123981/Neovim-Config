
return {
  "preservim/tagbar",
  cmd = "TagbarToggle",
  config = function()
    vim.g.tagbar_ctags_bin = 'D:\\ARCorner\\My_Setup\\Setups_for_coding\\Neovim setup\\Plugins Tools\\Tagbar\\Exuberant Ctags\\ctags.exe'
    vim.g.tagbar_ctags_args = '--extras=+q'
  end
}
