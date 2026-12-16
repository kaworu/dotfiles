setlocal shiftwidth=2 tabstop=2

if executable('jq')
    setlocal equalprg=jq
endif
