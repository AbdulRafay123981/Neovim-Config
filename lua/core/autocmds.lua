
-- Autosave
vim.api.nvim_create_autocmd({"InsertLeave", "TextChanged"}, { command = "silent! wall" })

-- Change directory to file on buffer enter
vim.api.nvim_create_autocmd("BufEnter", { command = "silent! lcd %:p:h" })
