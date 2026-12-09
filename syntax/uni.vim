" Syntax for UEFI UNI files.

if exists("b:current_syntax")
  finish
endif

runtime! syntax/c.vim
runtime! syntax/doxygen.vim

" set syntax is case sensetive {{{1
" "==========
syn case match

" Useful keywords for headers: {{{1
" "==========
syn match     uniDefines    "\M#langdef\>"
syn match     uniStart      "\M/=#"

" Any useful keywords: {{{1
" "==========
syn match     uniWords      "\M#string\>"
syn match     uniLanguage   "\M#language\>"
syn match     uniLocale     "\M\<\(\l\)\{2}-\(\u\)\{2}\>"
syn match     uniToken      "\M\<\(\u\|_\|\d\)\+\>"


hi def link uniDefines Include
hi def link uniStart Include
hi def link uniWords Statement
hi def link uniLanguage Type
hi def link uniLocale Constant
hi def link uniToken Identifier

let b:current_syntax = "uni"
