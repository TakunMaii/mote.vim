if exists('b:current_syntax')
  finish
endif

syntax case match

syntax keyword moteKeyword fn struct enum
syntax keyword moteConditional if else
syntax keyword moteRepeat for while do break continue defer
syntax keyword moteStatement return
syntax keyword moteStorageClass mut pub
syntax keyword moteBoolean true false
syntax keyword moteType void Type bool char Self Array Function
syntax keyword moteType i8 i16 i32 i64 u8 u16 u32 u64 f8 f16 f32 f64

syntax match moteBuiltinCall /@[A-Za-z_][A-Za-z0-9_]*\ze\s*(/
syntax match moteBuiltin /@[A-Za-z_][A-Za-z0-9_]*/
syntax match moteFunctionDecl /\<[A-Za-z_][A-Za-z0-9_]*\>\ze\s*=\s*fn\>/
syntax match moteTypeDecl /\<[A-Za-z_][A-Za-z0-9_]*\>\ze\s*=\s*\%(struct\|enum\)\>/
syntax match moteFunctionCall /\<[A-Za-z_][A-Za-z0-9_]*\>\ze\s*(/
syntax match moteMethodCall /\.\zs[A-Za-z_][A-Za-z0-9_]*\ze\s*(/
syntax match moteField /\.\zs[A-Za-z_][A-Za-z0-9_]*\ze\s*=/
syntax match moteMember /\.\zs[A-Za-z_][A-Za-z0-9_]*/
syntax match moteConstant /\<[A-Z][A-Z0-9_]*\>/
syntax match moteTypeName /\<[A-Z][a-zA-Z0-9]*\>/
syntax match moteNumber /\<[0-9][0-9_]*\(\.[0-9][0-9_]*\)\?\>/

syntax keyword moteTodo TODO FIXME XXX NOTE contained

syntax region moteString start=+"+ skip=+\\\\\|\\"+ end=+"+ keepend
syntax region moteChar start=+'+ skip=+\\\\\|\\'+ end=+'+ keepend

syntax match moteOperator /&&\|||/
syntax match moteOperator /==\|!=\|<=\|>=\|<<\|>>/
syntax match moteOperator /[=+\-*\/%&|^~!<>.:;,@]/

" Keep comment starters from being consumed by moteOperator.
" Exclude existing comments so `//` and `/*` inside comments stay plain comment text.
syntax region moteLineComment start=+//+ end=+$+ keepend contains=moteTodo containedin=ALLBUT,moteString,moteChar,moteLineComment,moteBlockComment
syntax region moteBlockComment start=+/\*+ end=+\*/+ keepend contains=moteTodo containedin=ALLBUT,moteString,moteChar,moteLineComment,moteBlockComment

" Keep multi-line C-style comments synchronized when entering the buffer mid-file.
syntax sync ccomment moteBlockComment

highlight default link moteKeyword Keyword
highlight default link moteConditional Conditional
highlight default link moteRepeat Repeat
highlight default link moteStatement Statement
highlight default link moteStorageClass StorageClass
highlight default link moteBoolean Boolean
highlight default link moteType Type
highlight default link moteTypeName Type
highlight default link moteTypeDecl Type
highlight default link moteBuiltinCall Function
highlight default link moteBuiltin Special
highlight default link moteFunctionDecl Function
highlight default link moteFunctionCall Function
highlight default link moteMethodCall Function
highlight default link moteField Identifier
highlight default link moteMember Identifier
highlight default link moteConstant Constant
highlight default link moteNumber Number
highlight default link moteTodo Todo
highlight default link moteLineComment Comment
highlight default link moteBlockComment Comment
highlight default link moteString String
highlight default link moteChar Character
highlight default link moteOperator Operator

let b:current_syntax = 'mote'
