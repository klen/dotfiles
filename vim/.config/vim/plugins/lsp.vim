" LSP client (yegappan/lsp)
" Options and servers live under lsp/ (sourced before packloadall); this file
" pulls in the post-load part: keymaps and autocommands.

scriptencoding utf-8

execute 'source' fnameescape(expand('<sfile>:p:h') . '/../lsp/init.vim')

nnoremap <silent> <leader>od <Cmd>LspDiag highlight toggle<CR>
