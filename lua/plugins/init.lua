-- Ensure lazy.nvim installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath
    })
end
vim.opt.rtp:prepend(lazypath)

-- Load all plugin modules
require("lazy").setup({
    require("plugins.alpha"),
    require("plugins.bufferline"),
    require("plugins.colorscheme"),
    require("plugins.lualine"),
    require("plugins.nvim-tree"),
    require("plugins.tagbar"),
    require("plugins.telescope"),
    require("plugins.treesitter"),
    require("plugins.other"),  -- any miscellaneous plugins
    require("plugins.lsp"),  
    require("plugins.autopairs"),  
    require("plugins.aerial"),  
})
