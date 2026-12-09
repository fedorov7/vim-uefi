" Header files can be detected as C++ by modern Vim/Neovim.
if &l:filetype ==# 'cpp' && expand('%:e') =~? '^h$' && get(g:, 'vim_uefi_c_overlay', 1)
  runtime! syntax/doxygen.vim
  runtime! syntax/kss.vim
endif
