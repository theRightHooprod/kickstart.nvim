local ls = require 'luasnip'
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
  s('newpage', {
    t {
      '\\newpage',
      '\\setcounter{equation}{0}',
    },
  }),

  s('codeanswer', {
    t {
      '\\begin{Verbatim}[fontsize=\\small, frame=single, numbers=left, formatcom=\\color{blue}]',
      '    ',
    },
    i(1),
    t {
      '',
      '\\end{Verbatim}',
    },
  }),

  s('cover', {
    t {
      '---',
      'title: "',
    },
    i(1, 'Title'),
    t {
      '"',
      'subtitle: "',
    },
    i(2, 'Nombre de la universidad'),
    t {
      '"',
      'author: "',
    },
    i(3, 'Tu nombre'),
    t {
      '"',
      'date: \\today',
      'toc-depth: 3',
      'header-includes:',
      '  - \\usepackage{titling}',
      '  - \\usepackage[spanish]{datetime2}',
      '  - \\renewcommand{\\contentsname}{Tabla de Contenidos}',
      '  - \\usepackage{comment}',
      '  - \\usepackage{titling}',
      '  - \\pretitle{\\begin{flushright}\\LARGE\\bfseries}',
      '  - \\posttitle{\\par\\end{flushright}\\vskip 0.5em}',
      '  - \\preauthor{\\begin{flushright}\\large\\bfseries}',
      '  - \\postauthor{\\end{flushright}}',
      '  - \\predate{\\begin{flushright}\\large\\bfseries}',
      '  - \\postdate{\\end{flushright}}',
      '  - \\usepackage{fancyhdr}',
      '  - \\pagestyle{fancy}',
      '  - \\renewcommand{\\headrulewidth}{0pt}',
      '  - \\setlength{\\headheight}{30pt}',
      '  - \\fancyhead[R]{\\parbox[b]{0.6\\textwidth}{\\raggedleft\\textbf{\\thetitle}}}',
      '  - \\fancyhead[L]{\\parbox[b]{0.35\\textwidth}{\\raggedright\\textbf{\\today}}}',
      '---',
    },
  }),
}
