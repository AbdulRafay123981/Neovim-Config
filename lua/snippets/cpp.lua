
-- snippets/cpp.lua
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets("cpp", {
    -- Main function (uni style)
    s("main", {
        t({"#include <iostream>", "using namespace std;", "", "main()"}),
        t({"{"}), t({"    "}), i(1), t({"", "}"}),
    }),

    -- cout << "";
    s("cout", {
        t("cout << "), i(1), t(" << endl;"),
    }),

    -- cin >> ;
    s("cin", {
        t("cin >> "), i(1), t(";"),
    }),
})
