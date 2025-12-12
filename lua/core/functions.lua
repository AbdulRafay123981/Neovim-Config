local M = {}

function M.ToggleTerminal()
  -- look for any terminal buffer
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buftype == "terminal" then
      -- close all windows showing that buffer
      for _, win in ipairs(vim.fn.win_findbuf(buf)) do
        vim.api.nvim_win_close(win, true)
      end
      -- wipe the buffer too
      vim.api.nvim_buf_delete(buf, { force = true })
      return
    end
  end

  -- no terminal open -> create one
  vim.cmd("split | terminal powershell")
  vim.cmd("startinsert")
end

return M
