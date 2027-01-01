" vim-plug ---------------------------------------------------------------------
set nocompatible              " be iMproved, required
filetype off                  " required

" Plugins are downloaded with :PlugInstall (the installer does it) instead of
" being copied into the repository, so :PlugUpdate can update them.
" clang_complete and vim-go are always downloaded but only loaded when
" libclang (clang package) and go are installed; otherwise every C/C++/Go file
" would show errors. (g: variables because Plug evaluates its arguments inside plug.vim)
let g:ba_has_libclang = !empty(glob('/usr/lib/libclang.so*', 0, 1))
let g:ba_has_go = executable('go')

call plug#begin('~/.vim/bundle')

Plug 'vim-scripts/c.vim'
Plug 'scrooloose/nerdtree'
Plug 'davidhalter/jedi-vim'
Plug 'xavierd/clang_complete', g:ba_has_libclang ? {} : { 'on': [] }
Plug 'fatih/vim-go', g:ba_has_go ? {} : { 'on': [] }
Plug 'rust-lang/rust.vim'
Plug 'Yggdroot/indentLine'
Plug 'lervag/vimtex'
" install_sync downloads the server without opening a :terminal (in vim,
" mkdp#util#install() starts a job and leaves vim +PlugInstall +qall hanging)
Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install_sync(v:true) }, 'for': ['markdown', 'vim-plug'] }

call plug#end()
" vim-plug ---------------------------------------------------------------------

" file type and syntax highliting on
filetype plugin indent on
syntax on

" whitespaces
autocmd ColorScheme * highlight ExtraWhitespace ctermbg=red guibg=red
highlight ExtraWhitespace ctermbg=cyan guibg=cyan
autocmd InsertLeave * redraw!
match ExtraWhitespace /\s\+$\| \+\ze\t/
autocmd BufWritePre * :%s/\s\+$//e

" color scheme
color leet2

" sessions
noremap <F1> :mksession! .vim.session <cr>
noremap <F2> :source .vim.session <cr>
noremap <F3> :! rm .vim.session <cr>

" for autoread to auto load
au FocusGained,BufEnter * :silent! !
au FocusLost,WinLeave * :silent! w

" specific settings
set fo+=t
set t_Co=256
" gvim: the same Terminus font and size as the terminals (urxvt, xterm)
if has('gui_running')
  set guifont=Terminus\ (TTF)\ 14
endif
set nocursorline
set title
set bs=2
set noautoindent
set ruler
set shortmess=aoOTI
set showmode
set splitbelow
set nomodeline
set showcmd
set showmatch
set tabstop=2
set shiftwidth=2
set expandtab
set cinoptions=(0,m1,:1
set tw=80
set formatoptions=tcqro2
set smartindent
set laststatus=2
" unnamed = PRIMARY selection (middle button), unnamedplus = CLIPBOARD (Ctrl+V).
" Needs vim with +clipboard: on Arch, the gvim package (it also ships terminal vim).
" Only when X is available: on a console without X every copy would give warning W23.
if has('clipboard_working')
  set clipboard=unnamed,unnamedplus
endif
set softtabstop=2
set showtabline=1
set sidescroll=5
set scrolloff=4
set hlsearch
set incsearch
set ignorecase
set smartcase
set foldmethod=marker
set ttyfast
set history=10000
set hidden
set colorcolumn=81
set number
set complete=.,w,b,u,t
set completeopt=longest,menuone,preview
set noswapfile
set foldlevelstart=0
set wildmenu
set wildmode=list:longest,full
set nowrap
set statusline=%{getcwd()}\/\%f%=%-14.(%l,%c%V%)\ %P
set autoread
set conceallevel=2
set concealcursor=vin

" backup
set undodir=~/.vim/tmp/undo//
set backupdir=~/.vim/tmp/backup//
set directory=~/.vim/tmp/swap//

" make directories automatically if they don't already exist
if !isdirectory(expand(&undodir))
    call mkdir(expand(&undodir), "p")
endif
if !isdirectory(expand(&backupdir))
    call mkdir(expand(&backupdir), "p")
endif
if !isdirectory(expand(&directory))
    call mkdir(expand(&directory), "p")
endif

" close brackets
:inoremap ( ()<Esc>i
:inoremap < <><Esc>i
:inoremap { {}<Esc>i
:inoremap [ []<Esc>i
:inoremap " ""<Esc>i
:inoremap ' ''<Esc>i
:inoremap ` ``<Esc>i

" cursorline
au WinLeave * set nocursorline
au WinEnter * set cursorline
set cursorline

" clang stuff
let g:clang_library_path='/usr/lib/'
let g:clang_user_options='|| exit 0'
let g:clang_complete_auto = 0
let g:clang_complete_macros = 1
let g:clang_complete_copen = 0
let g:clang_debug = 0
let g:clang_snippets=1
let g:clang_conceal_snippets=1
let g:clang_snippets_engine='clang_complete'
let g:clang_auto_select = 1
let g:clang_use_library = 1
let g:clang_complete_optional_args_in_snippets = 1

" jedi
let g:jedi#completions_enabled = 1
let g:jedi#force_py_version = 3

" identLine
let g:indentLine_char='|'
