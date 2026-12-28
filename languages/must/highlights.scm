; ==== Fallback / Variables ====
; MUST be at the top. This paints all identifiers as variables by default.
; More specific queries below will overwrite this color where appropriate.
(identifier) @variable


; ==== Keywords ====
[
  "pub"
  "extern"
  "module"
  "static"
  "type"
  "mut"
  "let"
  "in"
  "if"
  "else"
  "while"
  "match"
  "as"
] @keyword

"fn" @keyword.function

[
  "true"
  "false"
] @constant.builtin


; ==== Literals ====
(number_literal) @number
(float_literal) @number
(string_literal) @string
(char_literal) @character
(boolean_literal) @boolean


; ==== Types ====
(primitive_type) @type.builtin

(type_def (identifier) @type)
(type_path (identifier) @type)
(type_params (identifier) @type.parameter)

(struct_init_expr (expr_path (identifier) @type))
(anon_type_item (identifier) @property)


; ==== Modules & Statics ====
(module_def (identifier) @module)
(static_def (identifier) @constant)


; ==== Properties / Fields ====
(struct_init_field (identifier) @property)
(field_expr (identifier) @property .)
(variant_pattern (identifier) @property)


; ==== Functions ====
(fn_def (identifier) @function)

(call_expr
  . (expr_path (identifier) @function.call .))

(call_expr
  . (field_expr (identifier) @function.call .))

(generic_call_expr
  . (expr_path (identifier) @function.call .))

(generic_call_expr
  . (field_expr (identifier) @function.call .))


; ==== Parameters ====
(fn_arg (primitive_pattern (identifier) @variable.parameter))
(fn_arg (primitive_pattern (mut_pattern (identifier) @variable.parameter)))
(call_arg (identifier) @variable.parameter)


; ==== Operators ====
[
  "="
  "+" "-" "*" "/" "%"
  "==" "!=" "<" ">" "<=" ">="
  "&&" "||" "!" "&"
  ".."
  "->"
  "~"
  "::"
] @operator


; ==== Punctuation ====
[
  "(" ")"
  "[" "]"
  "{" "}"
  ".{"
] @punctuation.bracket

(type_app_open) @punctuation.bracket

[
  "." "," ":" ";"
  "|"
] @punctuation.delimiter


; ==== Comments ====
(comment) @comment
