" LSP setup: keymaps and autocommands, sourced after the plugin is loaded.
"
" Options and the server list are sourced by plugins/init.vim *before* packloadall
" — the plugin reads g:lsp_options and g:lsp_servers on load (:h g:lsp_servers).

scriptencoding utf-8

execute 'source' fnameescape(expand('<sfile>:p:h') . '/auto.vim')
