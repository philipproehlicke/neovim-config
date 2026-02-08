local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
  s("html5", {
    t({
      "<!DOCTYPE html>",
      '<html lang="',
    }),
    i(1, "en"),
    t({
      '">',
      "  <head>",
      '    <meta charset="UTF-8">',
      '    <meta name="viewport" content="width=device-width, initial-scale=1.0">',
      '    <meta http-equiv="X-UA-Compatible" content="ie=edge">',
      "    <title>",
    }),
    i(2, "My Website"),
    t({
      "</title>",
      '    <link rel="stylesheet" href="./style.css">',
      '    <link rel="icon" href="./favicon.ico" type="image/x-icon">',
      "  </head>",
      "  <body>",
      "    <main>",
      "        <h1>",
    }),
    i(3, "Welcome to My Website"),
    t({
      "</h1>",
      "    </main>",
      '    <script src="index.js"></script>',
      "  </body>",
      "</html>",
    }),
  }),
}
