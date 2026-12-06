" Global LSP options
" A dict, not a g:LspOptionsSet() call: the plugin applies g:lsp_options when it
" loads and only then registers g:lsp_servers (:h g:lsp_options). Calling the
" function after packloadall is too late, missing servers are reported anyway.

scriptencoding utf-8

let g:lsp_options = #{
    \ autoComplete: v:true,
    \ autoHighlightDiags: v:true,
    \ completionMatcher: 'fuzzy',
    \ ignoreMissingServer: v:true,
    \ popupBorder: v:true,
    \ showDiagWithSign: v:true,
    \ showInlayHints: v:false,
    \ useQuickfixForLocations: v:true,
    \ }
