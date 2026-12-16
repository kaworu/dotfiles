" style(9) and the kernel coding style: 8-column tabs, 80-column lines.
" The C++ ftplugin sources this file too.
setlocal shiftwidth=8 tabstop=8 noexpandtab textwidth=80

" = formats with clang-format only in a project that configures it:
" without a .clang-format, clang-format applies the LLVM style.
if executable('clang-format') && !empty(findfile('.clang-format', expand('%:p:h') . ';'))
    setlocal equalprg=clang-format
endif
