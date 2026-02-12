; Indentation rules for Miden Assembly (MASM)
; Blocks are delimited by keywords like begin/end, and control-flow constructs
; (if/else/end, while/end, repeat/end). We also indent between paired brackets.

; Top-level entrypoint block: indent until 'end'
(entrypoint
  body: (block)
  "end" @end) @indent

; Procedures: indent body until 'end'
(procedure
  body: (block)
  "end" @end) @indent

; While loops: indent body until 'end'
(while
  body: (block)
  "end" @end) @indent

; Repeat loops: indent body until 'end'
(repeat
  body: (block)
  "end" @end) @indent

; If with else: indent the then_body until 'else'
(if
  then_body: (block)
  "else" @end) @indent

; If without else: indent the then_body until 'end'
(if
  then_body: (block)
  "end" @end) @indent

; Else branch: indent the else_body from 'else' until 'end'
(if
  "else"
  else_body: (block)
  "end" @end) @indent

; Parenthesized constant groups: indent until ')'
(const_group
  ")" @end) @indent

; Word literals enclosed in brackets: indent until ']'
(word
  "]" @end) @indent
