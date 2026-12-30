" Scratchpad buffer so y/p/d/c work like normal vim and ZZ/ZQ/:q exit cleanly.
setlocal buftype=nofile
setlocal bufhidden=wipe
setlocal noswapfile
setlocal noundofile
setlocal nomodeline

" Load piped scrollback without leaving /tmp entries in viminfo or :oldfiles.
let s:file = $FOOT_SCROLLBACK_FILE
let s:clip = $FOOT_SCROLLBACK_CLIP
unlet! $FOOT_SCROLLBACK_FILE $FOOT_SCROLLBACK_CLIP

if !empty(s:file) && filereadable(s:file)
    let s:ul = &l:undolevels
    setlocal undolevels=-1
    silent! keepalt file scrollback
    silent! execute '0read ' . fnameescape(s:file)
    if line('$') > 1 && empty(getline('$'))
        silent! $delete _
    endif
    let &l:undolevels = s:ul
    setlocal nomodified
endif

" Start at the bottom, right where the terminal left off.
normal! G
normal! zb

" Track yanks so Wayland clipboard doesn't vanish when vim exits (if no clipboard manager runs).
let s:yanked = 0
let s:yank_lines = []
let s:yank_type = 'v'

function! s:on_yank() abort
    if v:event.regname ==# '+' || (empty(v:event.regname) && &clipboard =~# 'unnamedplus')
        let s:yanked = 1
        let s:yank_lines = copy(v:event.regcontents)
        let s:yank_type = v:event.regtype
    endif
endfunction

function! s:persist_clipboard() abort
    if !s:yanked || empty(s:clip)
        return
    endif
    " Only hand off if nothing else took over the clipboard while vim was open.
    if getreg('+', 1, 1) ==# s:yank_lines
        if s:yank_type ==# 'V'
            call writefile(s:yank_lines, s:clip)
        else
            call writefile(s:yank_lines, s:clip, 'b')
        endif
    endif
endfunction

augroup FootScrollbackClipboard
    autocmd!
    autocmd TextYankPost * call s:on_yank()
    autocmd VimLeavePre * call s:persist_clipboard()
augroup END
