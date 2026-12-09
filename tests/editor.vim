set nocompatible
set nomore noswapfile
let s:root = fnamemodify(expand('<sfile>:p'), ':h:h')
execute 'set runtimepath^=' . fnameescape(s:root)
execute 'set runtimepath+=' . fnameescape(s:root . '/after')
filetype plugin indent on
syntax enable
runtime plugin/vim_uefi.vim
let s:tmp = tempname()
call mkdir(s:tmp, 'p')
function! s:open(name, lines) abort
  let path = s:tmp . '/' . a:name
  call writefile(a:lines, path)
  execute 'silent edit! ' . fnameescape(path)
endfunction
function! s:group(line, col) abort
  return synIDattr(synID(a:line, a:col, 1), 'name')
endfunction
call s:open('example.inf', ['[Defines]', '  BASE_NAME = Example', '12.34', '12x34', 'gExampleTokenSpaceGuid.PcdExample', 'gExampleTokenSpaceGuidXPcdExample', '"text # literal"'])
call assert_equal('uefi', &l:filetype, 'EDK2 INF filetype')
call assert_equal('uefi', &l:syntax, 'EDK2 INF syntax')
call assert_equal('efiFloat', s:group(3, 3), 'decimal point belongs to float')
call assert_notequal('efiFloat', s:group(4, 3), 'non-decimal separator')
call assert_equal('efiToken', s:group(5, 1), 'qualified identifier')
call assert_notequal('efiToken', s:group(6, 1), 'unqualified identifier')
call assert_equal('efiString', s:group(7, 7), 'string containing comment marker')
call assert_equal('# %s', &l:commentstring, 'metadata commentstring')
call s:open('system.inf', ['[Version]', 'Signature="$Windows NT$"'])
call assert_notequal('uefi', &l:filetype, 'foreign INF')
call assert_notequal('uefi.doxygen', &l:syntax, 'foreign INF syntax')
call s:open('example.DEC', ['[Defines]', '  PACKAGE_NAME = Example'])
call assert_equal('uefi', &l:filetype, 'DEC filetype')
call s:open('example.DsC', ['[Defines]', '  PLATFORM_NAME = Example'])
call assert_equal('uefi', &l:filetype, 'mixed-case DSC filetype')
call s:open('include.inc', ['<?php', '$answer = 42;'])
call assert_notequal('uefi.doxygen', &l:syntax, 'foreign INC syntax')
call s:open('metadata.inc', ['[Packages]', '  Example/Example.dec'])
call assert_equal('uefi', &l:filetype, 'metadata INC filetype')
call assert_equal('# %s', &l:commentstring)
setlocal filetype=c
call assert_notequal('# %s', &l:commentstring, 'metadata options undone on filetype change')
call s:open('sample.dxs', ['int answer = 42;'])
call assert_equal('c', &l:filetype, 'DXS retains C filetype')
call s:open('messages.UNI', ['#string STR_EXAMPLE #language en-US "Hello"'])
call assert_equal('uni', &l:filetype, 'UNI filetype')
call assert_equal('uni', &l:syntax, 'UNI syntax')
call assert_equal('uniWords', s:group(1, 1), 'UNI directive')
call s:open('form.VfR', ['form', '  title = STRING_TOKEN(STR_EXAMPLE);', 'foo(bar)', 'object.member', 'objectXmember'])
call assert_equal('vfr', &l:filetype, 'VFR filetype')
call assert_equal('vfr', &l:syntax, 'VFR syntax')
call assert_equal('vfrSections', s:group(1, 1), 'VFR keyword')
call assert_equal('vfrStringToken', s:group(2, 24), 'STRING_TOKEN argument')
call assert_notequal('vfrStringToken', s:group(3, 5), 'ordinary function argument')
call assert_equal('vfrVariable', s:group(4, 1), 'dotted member')
call assert_notequal('vfrVariable', s:group(5, 1), 'plain identifier')
call s:open('sample.c', ['int x = 42;', 'EFI_STATUS status;'])
call assert_equal('c', &l:filetype, 'C filetype')
call assert_equal('c', &l:syntax, 'C retains standard syntax')
call assert_equal('uefiType', s:group(2, 1), 'C overlay')
call s:open('sample.cpp', ['EFI_STATUS status;'])
call assert_equal('cpp', &l:filetype, 'C++ filetype')
call assert_equal('cpp', &l:syntax, 'C++ retains standard syntax')
call assert_notequal('uefiType', s:group(1, 1), 'ordinary C++ syntax is unaffected')
call s:open('sample.h', ['EFI_STATUS status;'])
setlocal filetype=cpp
call assert_equal('uefiType', s:group(1, 1), 'C++-detected header gets overlay')
setlocal syntax=cpp
colorscheme default
call assert_equal('cpp', &l:syntax, 'colorscheme does not change explicit syntax')
call assert_equal(synIDtrans(hlID('Function')), synIDtrans(hlID('uefiFunction')), 'function highlight survives colorscheme')
call assert_equal(synIDtrans(hlID('Error')), synIDtrans(hlID('uefiError')), 'error highlight survives colorscheme')
let g:vim_uefi_c_overlay = 0
call s:open('ordinary.c', ['EFI_STATUS status;'])
call assert_notequal('uefiType', s:group(1, 1), 'overlay can be disabled')
let g:vim_uefi_c_overlay = 1
if !has('cscope')
  call assert_equal(0, exists(':UpdateCscope'), 'unsupported cscope command unavailable')
endif
call delete(s:tmp, 'rf')
if len(v:errors)
  for s:error in v:errors
    echomsg s:error
  endfor
  cquit
endif
qa!
