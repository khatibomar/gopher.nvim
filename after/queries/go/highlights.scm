; gopher.nvim — extra Treesitter highlights for Go
; These complement nvim-treesitter's built-in Go queries and lean into
; the theme's color philosophy: functions in Go blue, types in sky-blue,
; package names in blue-dim, error identifiers in red.

; Package declaration keyword
((package_clause
  (package_identifier) @module))

; Import paths  →  string-green but treated as module reference
((import_spec
  path: (interpreted_string_literal) @string.special.import))

; Builtin functions: make, new, append, len, cap, delete, close…
((call_expression
  function: (identifier) @function.builtin
  (#any-of? @function.builtin
    "make" "new" "append" "len" "cap" "delete" "close"
    "copy" "print" "println" "panic" "recover" "complex"
    "real" "imag" "clear" "min" "max")))

; Predeclared constants: true false nil iota
((identifier) @constant.builtin
  (#any-of? @constant.builtin "true" "false" "nil" "iota"))

; Error interface identifier  →  give it a subtle red tint
((type_spec
  name: (type_identifier) @type.error
  (#eq? @type.error "error")))

; Goroutine and defer keywords emphasis
((go_statement "go" @keyword.coroutine))
((defer_statement "defer" @keyword.coroutine))
