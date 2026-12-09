" Syntax for EDK2 metadata files.

if exists("b:current_syntax")
  finish
endif

" set syntax is case sensetive {{{1
" "==========
syn case match

" Comments: {{{1
" "==========
 syn cluster    efiCommentGroup contains=efiTodo
 syn keyword    efiTodo         contained FIXME TODO XXX
 syn match      efiComment       "^\s*\zs#.*$"   contains=@efiCommentGroup
 syn match      efiComment       "\s\zs#.*$"     contains=@efiCommentGroup
 syn match      efiQuickComment  contained  "#.*$"

" Guid: {{{1
" "==========
 syn match      efiGuid "\M\<\x\{8}-\x\{4}-\x\{4}-\x\{4}-\x\{12}\>" contains=efiInt
 syn match      efiGuidGlobalVar "\M\<g\w\+Guid\>"

" Types: {{{1
" "==========
 syn keyword    efiType UINT8 UINT16 UINT32 UINT64 UINT8z UINT16z UINT32z UINT64z BOOLEAN VOID

" Numbers and Constants: {{{1
" "==========
 syn match      efiHex      "\M\<0\(x\|X\)\x\{1,32}\>"
 syn match      efiInt      "\M\<\d\+\>\ze\(-\)\@!"
 syn match      efiFloat    "\M\<\d\+.\d\+\>"
 syn region     efiString   start=+L\="+ skip=+\\"+ end=+"+
 syn keyword    efiBoolean TRUE FALSE

" Idioms: {{{1
" "==========
 syn match      efiToken    "\M\<g\i\+TokenSpaceGuid.Pcd\i\+\>"
 syn match      efiPath     "\M/\=\(\w\+/\)\+\(\w\|.\|-\)\+\>"
 syn match      efiSource   "\M\s\+\zs\u\w\*.\w\+\ze\s\=$"
 syn match      efiLib      "\M\<\u\w\*Lib\>\ze\(/\|.\)\@!"
 syn match      efiPoint    "\M\<\u\w\*Point\>\ze\(/\)\@!"
 syn match      efiPreprocessor "\v^!((endif|else|include)|(if|ifndef|ifdef)\s+\$\(\i+\)).*$"
 syn match      efiArchSection  "\v\.(I(a|A)32|(x|X)64|IPF|E(bc|BC)|ARM|(c|C)ommon|USER_DEFINED)"
 syn match      efiArchConst    "\v\|=\zs(IA32|X64|IPF|EBC|ARM|common|Ebc|USER_DEFINED)\ze\|=/@!"
 syn match      efiEnv          "\M$(\w\+)"

" Special symbols: {{{1
" "==========
 syn match      efiParenthesis "\M\({\|}\|[\|]\||\|<\|>\)"

" Useful keywords for headers: {{{1
" "==========
 syn keyword    efiSection Defines Sources BuildOptions Binaries Includes Protocols Ppis Guids LibraryClasses Packages Dupex UserExtensions FeaturePcd Pcd FixedPcd PatchPcd PcdEx Depex UserExtensions PcdFeatureFlag PcdsFixedAtBuild PcdsPatchableInModule PcdsDynamic PcdsDinamicEx PcdsFeatureFlag PcdsDynamicEx SkuIds Libraries Components

" Any useful keywords: {{{1
" "==========
 syn keyword    infDefineSection INF_VERSION BASE_NAME EDK_RELEASE_VERSION PI_SPECIFICATION_VERSION UEFI_SPECIFICATION_VERSION FILE_GUID MODULE_TYPE VERSION_STRING LIBRARY_CLASS PCD_IS_DRIVER ENTRY_POINT UNLOAD_IMAGE CONSTRUCTOR DESTRUCTOR SHADOW PCI_DEVICE_ID PCI_VENDOR_ID PCI_CLASS_CODE PCI_COMPRESS UEFI_HII_RESOURCE_SECTION DEFINE SPEC CUSTOM_MAKEFILE DPX_SOUCE
 syn keyword    decDefineSection DEC_VERSION DEC_SPECIFICATION PACKAGE_NAME PACKAGE_GUID PACKAGE_VERSION
 syn keyword    dscDefineSection DSC_VERSION DSC_SPECIFICATION PLATFORM_NAME PLATFORM_GUID PLATFORM_VERSION SKUID_IDENTIFIER OUTPUT_DIRECTORY SUPPORTED_ARCHITECTURES BUILD_TARGETS FLASH_DEFINITION BUILD_NUMBER RFC_LANGUAGES ISO_LANGUAGES TIME_STAMP_FILE VPD_TOOL_GUID

" Constants: {{{1
" "==========
 syn keyword    efiModuleType BASE SEC PEI_CORE PEIM DXE_CORE DXE_DRIVER DXE_SAL_DRIVER DXE_RUNTIME_DRIVER SMM_CORE DXE_SMM_DRIVER UEFI_DRIVER UEFI_APPLICATION
 syn keyword    efiTool     MSFT GCC INTEL RVCT XCODE
 syn keyword    efiConst    DEFAULT BUILD RELEASE NULL DEBUG OR AND

hi def link efiTodo Todo
hi def link efiType Type
hi def link efiGuid Identifier
hi def link efiEnv Identifier
hi def link efiParenthesis Identifier
hi def link efiSection Statement
hi def link efiArchSection Statement
hi def link efiHex Number
hi def link efiFloat Float
hi def link efiModuleType Constant
hi def link efiInt Number
hi def link efiBoolean Constant
hi def link efiString String
hi def link efiTool Constant
hi def link efiConst Constant
hi def link efiArchConst Constant
hi def link efiComment Comment
hi def link efiPreprocessor Include
hi def link efiLib Type
hi def link efiToken Identifier
hi def link efiGuidGlobalVar Identifier
hi def link efiPoint Function
hi def link efiPath Directory
hi def link infDefineSection Keyword
hi def link decDefineSection Keyword
hi def link dscDefineSection Keyword
hi def link efiSource String

let b:current_syntax = "uefi"
