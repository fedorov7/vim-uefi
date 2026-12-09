" Exercise only the existing editor indexing command on a benign temporary project.
set nocompatible nomore noswapfile
if !has('cscope') || !executable(&cscopeprg)
  qa!
endif
let s:root = fnamemodify(expand('<sfile>:p'), ':h:h')
execute 'set runtimepath^=' . fnameescape(s:root)
nnoremap <F6> :echo 'user mapping'<CR>
runtime plugin/vim_uefi.vim
call assert_match('user mapping', maparg('<F6>', 'n'))
let s:tmp = tempname()
call mkdir(s:tmp . '/src', 'p')
call mkdir(s:tmp . '/tmp', 'p')
call writefile(['int other(void) { return 0; }'], s:tmp . '/src/main file.c')
call writefile(['int answer(void) { return 42; }'], s:tmp . '/src/plain.c')
call writefile(['int ignored;'], s:tmp . '/tmp/ignored.c')
execute 'cd ' . fnameescape(s:tmp)
UpdateCscope
call assert_true(filereadable('cscope.out'), 'database created')
call assert_true(filereadable('cscope.files'), 'file list created')
if filereadable('cscope.files')
  let s:list = join(readfile('cscope.files'), "\n")
  call assert_match('src/main file.c', s:list, 'space-containing filename indexed')
  call assert_true(stridx(s:list, fnamemodify('src/plain.c', ':p')) >= 0, 'absolute paths survive cwd changes')
  call assert_notmatch('ignored.c', s:list, 'tmp directory excluded')
endif
call assert_false(filereadable('cscope.filessort'), 'no unused sort output')
call assert_true(cscope_connection(), 'database connected')
UpdateCscope
call assert_true(cscope_connection(), 'database reconnects')
call mkdir(s:tmp . '/other')
execute 'cd ' . fnameescape(s:tmp . '/other')
cs find g answer
call assert_equal('plain.c', expand('%:t'), 'navigation after cwd change')
if cscope_connection()
  silent! cs kill -1
endif
cd /
call delete(s:tmp, 'rf')
if len(v:errors)
  for s:error in v:errors
    echomsg s:error
  endfor
  cquit
endif
qa!
