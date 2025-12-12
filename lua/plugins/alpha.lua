-- plugins/alpha.lua
return {
  "goolord/alpha-nvim",
  config = function()
    local ok, alpha = pcall(require, "alpha")
    if not ok then return end

    local dashboard = require("alpha.themes.dashboard")

    -- Header lines with separate highlight groups
    local header_lines = {
      { type = "text", val = [[ ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ]], opts = { hl = "AlphaHeaderBright", position = "center" } },
      { type = "text", val = [[ ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ]], opts = { hl = "AlphaHeaderBright", position = "center" } },
      { type = "text", val = [[ ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ]], opts = { hl = "AlphaHeaderMid",    position = "center" } },
      { type = "text", val = [[ ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ]], opts = { hl = "AlphaHeaderMid",    position = "center" } },
      { type = "text", val = [[ ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ]], opts = { hl = "AlphaHeaderDark",   position = "center" } },
      { type = "text", val = [[ ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ]], opts = { hl = "AlphaHeaderDark",   position = "center" } },
      { type = "text", val = [[            ⚡ Code. Create. Conquer. ⚡            ]], opts = { hl = "AlphaHeaderBright", position = "center" } },
    }

    -- Buttons
    dashboard.section.buttons.val = {
      dashboard.button("e", "   New file", ":ene <BAR> startinsert<CR>"),
      dashboard.button("f", "   Find file", ":Telescope find_files<CR>"),
      dashboard.button("b", "   File browser", ":Telescope file_browser<CR>"),
      dashboard.button("r", "   Recent", ":Telescope oldfiles<CR>"),
      dashboard.button("c", "   Config", ":e $MYVIMRC<CR>"),
      dashboard.button("q", "   Quit", ":qa<CR>"),
    }

    -- Apply highlight groups safely
    vim.schedule(function()
      vim.api.nvim_set_hl(0, "AlphaHeaderBright", { fg = "#7aa2f7", bold = true })
      vim.api.nvim_set_hl(0, "AlphaHeaderMid",    { fg = "#4e6e91", bold = true })
      vim.api.nvim_set_hl(0, "AlphaHeaderDark",   { fg = "#2c4a7d", bold = true })
      vim.api.nvim_set_hl(0, "AlphaButtons",      { fg = "#a9b1d6", bold = true })
      dashboard.section.buttons.opts.hl = "AlphaButtons"
    end)

    -- Function to center dashboard
    local function center_dashboard()
      local term_height = vim.api.nvim_win_get_height(0)
      local header_height = #header_lines
      local buttons_height = #dashboard.section.buttons.val * 3
      local content_height = header_height + buttons_height
      local top_padding = math.max(2, math.floor((term_height - content_height) / 2))

      local layout = {}
      table.insert(layout, { type = "padding", val = top_padding })
      for _, line in ipairs(header_lines) do
        table.insert(layout, line)
      end
      table.insert(layout, { type = "padding", val = 4 })
      table.insert(layout, dashboard.section.buttons)
      return layout
    end

    dashboard.config.layout = center_dashboard()

    -- Setup alpha (this is the missing piece 🔑)
    alpha.setup(dashboard.config)

    -- Re-center on resize
    vim.api.nvim_create_autocmd("VimResized", {
      callback = function()
        dashboard.config.layout = center_dashboard()
        alpha.setup(dashboard.config)
      end,
    })

    -- Open on startup when no file given
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        if vim.fn.argc() == 0 then
          require("alpha").start(true)
        end
      end,
    })

    -- Re-open dashboard if last buffer closed
    vim.api.nvim_create_autocmd({ "BufDelete", "BufWipeout" }, {
      callback = function()
        vim.defer_fn(function()
          local listed = vim.fn.getbufinfo({ buflisted = 1 })
          local real_count = 0
          for _, b in ipairs(listed) do
            if b.name ~= "" and vim.bo[b.bufnr].filetype ~= "alpha" then
              real_count = real_count + 1
            end
          end
          if real_count == 0 then require("alpha").start(true) end
        end, 100)
      end,
    })
  end,
}
