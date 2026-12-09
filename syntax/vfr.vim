" Syntax for UEFI VFR files.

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
syn keyword     vfrSections formset endformset form endform subtitle label varstore defaultvarstore efivarstore namevaluevarstore string endstring checkbox endcheckbox formmap image locked rule endrule resetbutton endresetbutton option read write action endaction oneof endoneof numeric endnumeric date enddate time endtime string endstring password endpassword orderedlist endlist banner guidop endguidop modal dup questionref ruleref stringref pushthis security get length
syn keyword     vfrStatement disableif endif suppressif inconsistentif nosubmitif grayoutif ideqval ideqid ideqvallist

" Any useful keywords: {{{1
" "==========
syn keyword    vfrWords    guid title help class subclass classguid formid varid name attribute prompt flags key text questionid question minsize maxsize maptitle mapguid devicepath formsetguid default refresh interval defaultstore minimum maximum step refreshguid config hour minute second value year month day line align timeout datatype
 syn keyword    vfrFlags    READ_ONLY INTERACTIVE RESET_REQUIRED OPTIONS_ONLY HORIZONTAL CHECKBOX_DEFAULT CHECKBOX_DEFAULT_MFG MULTI_LINE UNIQUE NOEMPTY YEAR_SUPPRESS MONTH_SUPPRESS DAY_SUPPRESS STORAGE_NORMAL STORAGE_TIME STORAGE_WAKEUP HOUR_SUPPRESS MINUTE_SUPPRESS SECOND_SUPPRESS
 syn keyword    vfrOptions  OPTION_DEFAULT OPTION_DEFAULT_MFG DEFAULT left center right
 syn keyword    vfrSimple   AND OR TRUE FALSE NOT
 syn match      vfrToken    "\M\<\I\i\*\>"
 syn keyword    vfrConst    STRING_TOKEN nextgroup=vfrTokenArgs skipwhite
 syn region     vfrTokenArgs contained transparent matchgroup=vfrParenthesis start="(" end=")" contains=vfrStringToken
 syn match      vfrStringToken contained "\h\w*"
 syn match      vfrVariable "\M\<\I\i\*\(.\I\i\*\)\+\>"
 syn match      vfrParenthesis "\M\((\|)\||\)"

hi def link vfrSections Statement
hi def link vfrWords Type
hi def link vfrToken Include
hi def link vfrConst Identifier
hi def link vfrParenthesis Identifier
hi def link vfrFlags Constant
hi def link vfrOptions Constant
hi def link vfrSimple Constant
hi def link vfrStatement Conditional
hi def link vfrStringToken String
hi def link vfrVariable Identifier

let b:current_syntax = "vfr"
