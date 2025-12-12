-- Load core settings
require("core.settings")
require("core.keymaps")
require("core.autocmds")
require("core.functions")

-- Load plugins via Lazy.nvim
require("plugins")


require("luasnip.loaders.from_lua").load({ paths = "C:\\Users\\A\\AppData\\Local\\nvim\\lua\\snippets" })
