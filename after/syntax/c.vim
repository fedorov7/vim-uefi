" Keep the normal C syntax and add the plugin's optional keyword overlay.
if &l:filetype ==# 'c' && get(g:, 'vim_uefi_c_overlay', 1)
  runtime! syntax/doxygen.vim
  runtime! syntax/kss.vim
endif
