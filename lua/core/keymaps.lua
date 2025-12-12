
local map = vim.keymap.set
local funcs = require("core.functions") -- import your custom functions

-- Plugin toggles
map("n", "<F2>", ":NvimTreeToggle<CR>")
map("n", "<F3>", ":TagbarToggle<CR>")

-- Terminal toggle
map("n", "<F5>", funcs.ToggleTerminal, { noremap = true, silent = true })
map("t", "<F5>", function()
  vim.api.nvim_feedkeys(
    vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true),
    "n",
    true
  )
  funcs.ToggleTerminal()
end, { noremap = true, silent = true })

-- Save / Quit
map("n", "<C-s>", ":w<CR>")
map("n", "<C-q>", ":q<CR>")
map("n", "<C-x>", ":wq<CR>")

-- Increment / Decrement numbers under cursor
map("n", "<leader>a", "<C-a>", { noremap = true, silent = true })  -- increment
map("n", "<leader>d", "<C-x>", { noremap = true, silent = true })  -- decrement

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>")
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>")
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>")
map("n", "<leader>fs", function()
  require("telescope").extensions.file_browser.file_browser({
    cwd = vim.fn.expand("%:p:h"),
  })
end)
map("n", "<leader>fc", function()
  require("telescope").extensions.file_browser.file_browser({ cwd = "C:/" })
end)
map("n", "<leader>fd", function()
  require("telescope").extensions.file_browser.file_browser({ cwd = "D:/" })
end)
map("n", "<leader>fe", function()
  require("telescope").extensions.file_browser.file_browser({ cwd = "E:/" })
end)

-- Mode switching
map("i", "jj", "<Esc>")
map("t", "jj", "<C-\\><C-n>")
map("c", "jj", "<C-c>")

-- Clipboard
map("n", "<leader>y", '"+yy')
map("v", "<leader>y", '"+y')
map("n", "<leader>p", '"+p')
map("v", "<leader>p", '"+p')

-- Bufferline
map("n", "<Tab>", ":BufferLineCycleNext<CR>")
map("n", "<S-Tab>", ":BufferLineCyclePrev<CR>")
map("n", "<leader>c", ":bdelete<CR>")
map("n", "<leader>x", ":BufferLinePickClose<CR>")

