" Neovim's LSP keys (grn, grr, gri, grt, gO) and the clangd keys of vimrc
" (<leader>c, <leader>a), served by vim-go in Go buffers, so the same keys
" do the same thing in Go and in C. vim-go already maps gd and K.
nmap <buffer> grn <Plug>(go-rename)
nmap <buffer> grr <Plug>(go-referrers)
nmap <buffer> gri <Plug>(go-implements)
nmap <buffer> grt <Plug>(go-def-type)
nmap <buffer> gO  <Plug>(go-decls)
nmap <buffer> <leader>c <Plug>(go-callers)
nmap <buffer> <leader>a <Plug>(go-alternate-edit)
