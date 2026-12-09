" Detect EDK2 file types without changing unrelated C, include or INF buffers.
function! s:DetectMetadata(allow_empty) abort
  if a:allow_empty && line('$') == 1 && getline(1) =~# '^\s*$'
    setlocal filetype=uefi
    return
  endif
  for text in getline(1, min([line('$'), 200]))
    if text =~? '^\s*\[\s*\%(Defines\|Sources\|Packages\|LibraryClasses\|Components\|Guids\|Protocols\|Ppis\|Pcds\w*\|BuildOptions\|Binaries\|Includes\)\%([.,[:space:]]\|\]\)'
      setlocal filetype=uefi
      return
    endif
  endfor
endfunction

augroup vim_uefi_filetype
  autocmd!
  autocmd BufRead,BufNewFile *.[uU][nN][iI] setlocal filetype=uni
  autocmd BufRead,BufNewFile *.[vV][fF][rR] setlocal filetype=vfr
  autocmd BufRead,BufNewFile *.[dD][sS][cC],*.[fF][dD][fF] setlocal filetype=uefi
  autocmd BufRead,BufNewFile *.[iI][nN][fF],*.[dD][eE][cC] call s:DetectMetadata(1)
  autocmd BufRead,BufNewFile *.[iI][nN][cC] call s:DetectMetadata(0)
  autocmd BufRead,BufNewFile *.[dD][xX][sS] setlocal filetype=c
augroup END
