local ls = require 'luasnip'
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
  s('domain', {
    t '(define (domain ',
    i(1, 'name'),
    t ')',
    t { '', '  (:requirements :strips)' },
    t { '', '  (:predicates ', '    ' },
    i(2),
    t ')',
    t { '', '  ' },
    i(0),
    t { '', ')' },
  }),
}
