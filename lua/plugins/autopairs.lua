return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  config = function()
    local npairs = require("nvim-autopairs")

    npairs.setup({
      disable_filetype = { "TelescopePrompt" },
      disable_in_macro = true,
      disable_in_visualblock = false,
      ignored_next_char = "[%w%.]", -- don't add pairs after words or dots
      enable_check_bracket_line = true,
      check_ts = true, -- use Treesitter to check context
      fast_wrap = {},
    })

    -- Disable angle brackets specifically
    npairs.remove_rule("<")
  end,
}
