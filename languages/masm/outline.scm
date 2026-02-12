; Minimal outline: show MASM procedures in the code outline

; Procedures with unquoted identifiers
(procedure
  name: (identifier) @name) @item

; Procedures with quoted identifiers (aliased string)
(procedure
  name: (quoted_ident (string_content) @name)) @item
