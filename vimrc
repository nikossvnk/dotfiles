" ~/.vimrc — Vim 9.2
" Plugins are native packages: ~/.vim/pack/plugins/start/* (update: see :help packages)

" Vim's own sane defaults (skipped automatically once a ~/.vimrc exists).
unlet! skip_defaults_vim
source $VIMRUNTIME/defaults.vim

let mapleader = ' '

" ---------------------------------------------------------------- built-in packages
packadd! comment        " gcc / gc{motion} to toggle comments
packadd! editorconfig   " respect .editorconfig files
packadd! hlyank         " briefly highlight yanked text
packadd! matchit        " % jumps between if/else/end, HTML tags, ...
packadd! nohlsearch     " clear search highlight once the cursor moves away

" ---------------------------------------------------------------- general
set hidden                      " switch buffers without saving
set autoread                    " reload files changed outside Vim
set mouse=a
set belloff=all
set updatetime=300              " faster CursorHold (git signs)
set history=1000
set viminfo='200,<500,s10,h     " Fedora's /etc/vimrc keeps only 20 files
set encoding=utf-8

" Swap, backup and persistent undo kept out of the working directory.
for s:dir in ['swap', 'backup', 'undo']
  if !isdirectory($HOME . '/.vim/' . s:dir)
    call mkdir($HOME . '/.vim/' . s:dir, 'p', 0700)
  endif
endfor
set directory=~/.vim/swap//
set backupdir=~/.vim/backup//
set undodir=~/.vim/undo//
set backup undofile

" ---------------------------------------------------------------- UI
set number relativenumber
set cursorline
set signcolumn=yes
set laststatus=2
set showmatch
set splitright splitbelow
set scrolloff=8 sidescrolloff=8
set smoothscroll
set linebreak breakindent       " soft-wrap at word boundaries, keep indent
set list listchars=tab:»\ ,trail:·,nbsp:␣,extends:›,precedes:‹
set fillchars=vert:│,fold:\ ,eob:\ 
set shortmess+=cI
set jumpoptions=stack

if $COLORTERM =~# 'truecolor\|24bit' || has('gui_running')
  set termguicolors
endif
set background=dark
set noshowmode                  " the statusline shows the mode

" Nord on a midnight background: the terminal's own background shows through.
" Palette: midnight #11141a  night #1b1f27  polar #2e3440 #3b4252 #4c566a
"          snow #d8dee9  frost #8fbcbb #88c0d0 #81a1c1 #5e81ac
"          red #bf616a  orange #d08770  yellow #ebcb8b  green #a3be8c  purple #b48ead
function! s:MidnightColors() abort
  let l:c = {'night': ['#1b1f27', 234], 'polar1': ['#3b4252', 237], 'polar3': ['#4c566a', 240],
        \ 'snow': ['#d8dee9', 253], 'frost': ['#88c0d0', 110], 'teal': ['#8fbcbb', 109],
        \ 'blue': ['#5e81ac', 67], 'red': ['#bf616a', 131], 'orange': ['#d08770', 173],
        \ 'yellow': ['#ebcb8b', 222], 'green': ['#a3be8c', 144], 'purple': ['#b48ead', 139]}
  let l:groups = {
        \ 'StlNormal': ['frost', 'night', 'bold'], 'StlInsert': ['green', 'night', 'bold'],
        \ 'StlVisual': ['purple', 'night', 'bold'], 'StlReplace': ['red', 'night', 'bold'],
        \ 'StlCommand': ['yellow', 'night', 'bold'], 'StlTerminal': ['teal', 'night', 'bold'],
        \ 'StlSection': ['polar3', 'night', 'NONE'], 'StlFile': ['snow', 'night', 'NONE'],
        \ 'StlMod': ['orange', 'night', 'bold'], 'StlMid': ['polar3', 'night', 'NONE'],
        \ 'StlAdd': ['green', 'night', 'NONE'], 'StlChange': ['yellow', 'night', 'NONE'],
        \ 'StlDel': ['red', 'night', 'NONE'], 'StatusLineNC': ['polar3', 'night', 'NONE'],
        \ 'StatusLine': ['snow', 'night', 'NONE']}
  for [l:name, l:spec] in items(l:groups)
    let [l:fg, l:bg, l:attr] = [l:c[l:spec[0]], l:c[l:spec[1]], l:spec[2]]
    execute printf('highlight %s guifg=%s guibg=%s ctermfg=%d ctermbg=%d gui=%s cterm=%s',
          \ l:name, l:fg[0], l:bg[0], l:fg[1], l:bg[1], l:attr, l:attr)
  endfor
  " Let the terminal's midnight background show through; keep the chrome quiet.
  for l:group in ['Normal', 'NonText', 'EndOfBuffer', 'SignColumn', 'LineNr', 'FoldColumn', 'VertSplit',
        \ 'GitGutterAdd', 'GitGutterChange', 'GitGutterDelete', 'GitGutterChangeDelete']
    execute 'highlight' l:group 'guibg=NONE ctermbg=NONE'
  endfor
  highlight VertSplit guifg=#2e3440 ctermfg=236
  highlight CursorLine guibg=#1b1f27 ctermbg=234
  highlight CursorLineNr guifg=#88c0d0 guibg=NONE gui=bold ctermfg=110 ctermbg=NONE cterm=bold
endfunction
augroup midnight_colors
  autocmd!
  autocmd ColorScheme nord call s:MidnightColors()
augroup END
let g:nord_italic = 1
let g:nord_italic_comments = 1
try
  colorscheme nord               " ~/.vim/pack/plugins/start/nord-vim
catch /E185/
  colorscheme habamax
endtry

" Bar cursor in insert mode, underline in replace mode, block elsewhere.
let &t_SI = "\e[6 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"

" Statusline: mode, git branch, file, flags | git changes, filetype, encoding, position.
function! s:CacheBranch() abort
  let b:gitbranch_head = ''
  if empty(&buftype) && executable('git')
    let l:out = trim(system('git -C ' . shellescape(expand('%:p:h')) . ' branch --show-current 2>/dev/null'))
    if !v:shell_error
      let b:gitbranch_head = l:out
    endif
  endif
endfunction
augroup statusline_git
  autocmd!
  autocmd BufEnter,FocusGained,ShellCmdPost * call s:CacheBranch()
  autocmd ModeChanged * redrawstatus
augroup END

let s:modes = {
      \ 'n': ['NOR', 'StlNormal'], 'i': ['INS', 'StlInsert'], 'R': ['REP', 'StlReplace'],
      \ 'v': ['VIS', 'StlVisual'], 'V': ['V-L', 'StlVisual'], "\<C-V>": ['V-B', 'StlVisual'],
      \ 's': ['SEL', 'StlVisual'], 'S': ['S-L', 'StlVisual'], "\<C-S>": ['S-B', 'StlVisual'],
      \ 'c': ['CMD', 'StlCommand'], 't': ['TRM', 'StlTerminal']}

" Terminal-style statusline: [NOR] git:(main) file ●   +1 ~2 -3  vim │ utf-8 │ 12:4 37%
function! Statusline() abort
  let l:buf = winbufnr(g:statusline_winid)
  let l:name = '%<%f '
  if g:statusline_winid != win_getid()
    return '      ' . l:name . '%m%r%=%l:%c '
  endif
  let [l:label, l:hl] = get(s:modes, mode()[0], ['NOR', 'StlNormal'])
  let l:s = '%#' . l:hl . '# [' . l:label . '] '
  let l:branch = getbufvar(l:buf, 'gitbranch_head', '')
  if !empty(l:branch)
    let l:s .= '%#StlSection#git:(' . l:branch . ') '
  endif
  let l:s .= '%#StlFile#' . l:name . '%#StlMod#%{&modified ? "● " : ""}%{&readonly ? "[ro] " : ""}'
  let l:s .= '%#StlMid#%h%w%q%='
  if exists('*GitGutterGetHunkSummary')
    let [l:a, l:m, l:r] = GitGutterGetHunkSummary()
    let l:s .= (l:a ? '%#StlAdd#+' . l:a . ' ' : '') . (l:m ? '%#StlChange#~' . l:m . ' ' : '')
          \ . (l:r ? '%#StlDel#-' . l:r . ' ' : '')
  endif
  let l:s .= '%#StlSection# %{&filetype} │ %{&fenc ?? &enc}%{&ff ==# "unix" ? "" : " " . &ff} │ '
  let l:s .= '%#' . l:hl . '#%l:%c %p%% '
  return l:s
endfunction
set statusline=%!Statusline()

" ---------------------------------------------------------------- editing
set expandtab shiftwidth=4 softtabstop=-1 tabstop=8
set autoindent smartindent shiftround
set nojoinspaces
set virtualedit=block
set formatoptions+=j            " remove comment leader when joining lines
set diffopt+=algorithm:histogram

" ---------------------------------------------------------------- search
set ignorecase smartcase hlsearch incsearch
if executable('rg')
  set grepprg=rg\ --vimgrep\ --smart-case\ --hidden\ -g\ '!.git'
  set grepformat=%f:%l:%c:%m
endif

" ---------------------------------------------------------------- completion
" Command line: popup suggestions as you type (:, / and ?).
set wildmenu wildignorecase
set wildmode=noselect:lastused,full
set wildoptions=pum,fuzzy
set wildignore+=*.o,*.pyc,*/.git/*,*/node_modules/*,*/target/*,*/dist/*,*/build/*
set pumheight=15

" Insert mode: suggestions from open buffers as you type.
set autocomplete autocompletedelay=80
set complete=.^5,w^5,b^5,u^5
set completeopt=menuone,noselect,popup,fuzzy

" Fuzzy, project-wide :find (respects .gitignore when ripgrep is available).
let s:filescache = []
function! FuzzyFind(arg, _) abort
  if empty(s:filescache)
    autocmd CmdlineLeave : ++once let s:filescache = []
    if executable('rg')
      let s:filescache = systemlist('rg --files --hidden -g "!.git" 2>/dev/null')
    else
      let s:filescache = filter(expand('**', 1, 1), '!isdirectory(v:val)')
    endif
  endif
  return empty(a:arg) ? s:filescache : matchfuzzy(s:filescache, a:arg)
endfunction
set findfunc=FuzzyFind

augroup cmdline_complete
  autocmd!
  autocmd CmdlineChanged [:\/\?] call wildtrigger()
  " :find without picking an item opens the best match.
  autocmd CmdlineLeavePre :
        \ if getcmdline() =~# '^\s*fin\%[d]\s' && get(cmdcomplete_info(), 'matches', []) != []
        \     && cmdcomplete_info().selected == -1 |
        \   call setcmdline('find ' . cmdcomplete_info().matches[0]) |
        \ endif
augroup END

" ---------------------------------------------------------------- system clipboard
" This Vim build has no +clipboard; route "+ and "* through wl-clipboard instead.
if executable('wl-copy') && executable('wl-paste')
  function! s:WlAvailable() abort
    return !empty($WAYLAND_DISPLAY)
  endfunction
  function! s:WlCopy(reg, type, lines) abort
    let l:text = join(a:lines, "\n") . (a:type ==# 'V' ? "\n" : '')
    silent call system('wl-copy' . (a:reg ==# '*' ? ' --primary' : ''), l:text)
  endfunction
  function! s:WlPaste(reg) abort
    silent let l:text = system('wl-paste --no-newline' . (a:reg ==# '*' ? ' --primary' : '') . ' 2>/dev/null')
    if v:shell_error
      return ('', [])
    endif
    let l:linewise = l:text =~# '\n$'
    let l:lines = split(l:text, "\n", 1)
    if l:linewise
      call remove(l:lines, -1)
    endif
    return (l:linewise ? 'V' : 'v', l:lines)
  endfunction
  let v:clipproviders['wl'] = {
        \ 'available': function('s:WlAvailable'),
        \ 'copy': {'+': function('s:WlCopy'), '*': function('s:WlCopy')},
        \ 'paste': {'+': function('s:WlPaste'), '*': function('s:WlPaste')},
        \ }
  set clipmethod^=wl
endif

" ---------------------------------------------------------------- mappings
" Y yanks to end of line, like D and C.
nnoremap Y y$

" System clipboard.
nnoremap <Leader>y "+y
xnoremap <Leader>y "+y
nnoremap <Leader>Y "+y$
nnoremap <Leader>p "+p
xnoremap <Leader>p "+p
nnoremap <Leader>P "+P

" Files, buffers, grep.
nnoremap <Leader>f :find<Space>
nnoremap <Leader>b :buffer<Space>
nnoremap <Leader>e :Explore<CR>
nnoremap <Leader>/ :silent grep!<Space>
nnoremap <Leader>* :silent grep! -w <C-R>=shellescape(expand('<cword>'))<CR><CR>
nnoremap <Leader>w :update<CR>
nnoremap <Leader>q :quit<CR>

" Command-line history stays on <Up>/<Down> even with the popup menu.
cnoremap <expr> <Up>   wildmenumode() ? "\<C-E>\<Up>"   : "\<Up>"
cnoremap <expr> <Down> wildmenumode() ? "\<C-E>\<Down>" : "\<Down>"

" Insert-mode completion: <Tab>/<S-Tab> cycle the popup, <CR> accepts.
inoremap <expr> <Tab>   pumvisible() ? "\<C-N>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-P>" : "\<S-Tab>"
inoremap <expr> <CR>    pumvisible() && complete_info(['selected']).selected != -1 ? "\<C-Y>" : "\<CR>"

" Window navigation.
nnoremap <C-H> <C-W>h
nnoremap <C-J> <C-W>j
nnoremap <C-K> <C-W>k
nnoremap <C-L> <C-W>l

" Buffers and quickfix.
nnoremap [b :bprevious<CR>
nnoremap ]b :bnext<CR>
nnoremap [q :cprevious<CR>zz
nnoremap ]q :cnext<CR>zz

" Move selected lines; keep selection when indenting.
xnoremap J :move '>+1<CR>gv=gv
xnoremap K :move '<-2<CR>gv=gv
xnoremap < <gv
xnoremap > >gv

" Paste over a selection without losing the yanked text.
xnoremap p P

" ---------------------------------------------------------------- autocommands
augroup vimrc
  autocmd!
  " Pick up external changes when returning to Vim.
  autocmd FocusGained,BufEnter,CursorHold * if mode() !=# 'c' && getcmdwintype() ==# '' | silent! checktime | endif
  " Open the quickfix list after :grep / :make.
  autocmd QuickFixCmdPost [^l]* cwindow
  autocmd QuickFixCmdPost l* lwindow
  " Equalize splits when the terminal is resized.
  autocmd VimResized * wincmd =
  " Two-space indent for languages that conventionally use it.
  autocmd FileType javascript,typescript,typescriptreact,javascriptreact,json,jsonc,yaml,html,css,scss,vue,svelte,lua,ruby,nix
        \ setlocal shiftwidth=2
  " Go and Makefiles use real tabs.
  autocmd FileType go,make setlocal noexpandtab shiftwidth=0
  " Prose: wrap and spellcheck.
  autocmd FileType markdown,gitcommit,text setlocal spell spelllang=en
augroup END

" ---------------------------------------------------------------- plugins
" vim-gitgutter: ]c / [c jump between hunks, <Leader>hp preview, <Leader>hs stage, <Leader>hu undo.
let g:gitgutter_sign_added = '▎'
let g:gitgutter_sign_modified = '▎'
let g:gitgutter_sign_removed = '▁'
let g:gitgutter_sign_modified_removed = '▎'
