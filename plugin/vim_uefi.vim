" vim_uefi.vim - optional legacy cscope integration for Vim.
if exists('g:loaded_vim_uefi') || &cp
  finish
endif
let g:loaded_vim_uefi = 1

" Modern Neovim has no native cscope command. Leave navigation to its LSP.
if !has('cscope')
  finish
endif

function! s:UpdateCscope() abort
  if !executable(&cscopeprg) || !executable('find')
    echoerr 'vim-uefi: cscope and find must be installed'
    return
  endif

  " Scan once, relative to the current directory, rather than interpolating pwd
  " into multiple shell commands. Retain the original extensions and tmp filter.
  let extensions = ['h', 'hpp', 'c', 'conf', 'cmake', 'bbappend', 'bb', 'txt', 'cpp', 'inf', 'dec', 'dsc', 'uni', 'vfr']
  let patterns = map(extensions, '"-iname " . shellescape("*." . v:val)')
  let files = systemlist('find . -type d -name tmp -prune -o -type f \( ' . join(patterns, ' -o ') . ' \) -print')
  if v:shell_error
    echoerr 'vim-uefi: failed to enumerate project files'
    return
  endif
  if empty(files)
    echoerr 'vim-uefi: no project files found'
    return
  endif
  for file in files
    if file !~# '^\./' || !filereadable(file)
      echoerr 'vim-uefi: unsupported filename in cscope file list'
      return
    endif
  endfor
  " Preserve absolute paths so navigation still works after :cd.
  " cscope accepts double-quoted paths containing spaces.
  call map(files, 'fnamemodify(v:val, ":p")')
  call sort(files)
  call writefile(map(files, '"\"" . escape(v:val, "\\\"") . "\""'), 'cscope.files')
  let output = system(shellescape(&cscopeprg) . ' -b -q -k -i cscope.files')
  if v:shell_error || !filereadable('cscope.out')
    echoerr 'vim-uefi: cscope index failed: ' . substitute(output, '\n\+$', '', '')
    return
  endif

  " Only reload this project's database; never kill all existing connections.
  let database = fnamemodify('cscope.out', ':p')
  try
    if cscope_connection(2, database)
      execute 'cscope kill ' . fnameescape(database)
    endif
    cscope add cscope.out
  catch /^Vim\%((\a\+)\)\=:E\d\+:/
    echohl WarningMsg
    echomsg 'vim-uefi: index generated, but Vim could not attach it: ' . v:exception
    echohl None
    return
  endtry
  echomsg 'Cscope database updated'
endfunction

command! -nargs=0 UpdateCscope call s:UpdateCscope()
if maparg('<F6>', 'n') ==# ''
  nnoremap <silent> <F6> :UpdateCscope<CR>
endif
