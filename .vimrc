" ========== General ==========
set nocompatible              " Disable vi compatibility
syntax on                     " Syntax highlighting
filetype plugin indent on     " Filetype detection + plugin + indent

" ========== Display ==========
set number                    " Line numbers
set relativenumber            " Relative line numbers (v7.3+)
set ruler                     " Cursor position in bottom-right
set showcmd                   " Show incomplete commands
set laststatus=2              " Always show status bar
set cursorline                " Highlight current line
set wildmenu                  " Command-line completion menu
set scrolloff=5               " Keep 5 lines above/below cursor
set t_Co=256                  " 256 colors
set background=light

" ========== Indentation ==========
set expandtab                 " Convert tabs to spaces
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent
set smartindent

" ========== Search ==========
set hlsearch                  " Highlight matches
set incsearch                 " Incremental search
set ignorecase                " Case insensitive
set smartcase                 " Case sensitive when uppercase present
nnoremap <silent> <leader><space> :nohlsearch<CR>

" ========== Editing ==========
set backspace=indent,eol,start
set clipboard=unnamed         " Share system clipboard (requires +clipboard)
set mouse=a                   " Mouse support
set hidden                    " Allow unsaved buffers in background
set history=1000
set autoread                  " Auto-reload externally changed files
set noswapfile
set nobackup
set encoding=utf-8
set fileencodings=utf-8,gbk,gb2312,gb18030,big5,latin1

" ========== Filetype-specific indentation ==========
autocmd FileType python setlocal ts=4 sw=4 sts=4 et
autocmd FileType yaml,json,html,css,javascript setlocal ts=2 sw=2 sts=2 et
autocmd FileType make setlocal noexpandtab

" ========== netrw ==========
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_winsize = 25

" ========== Key mappings ==========
let mapleader = " "

" Window navigation
nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l

" Window resize
nnoremap <leader>, <C-w><
nnoremap <leader>- <C-w>-
nnoremap <leader>= <C-w>+
nnoremap <leader>. <C-w>>

" Window split
nnoremap <leader>sh <C-w>s
nnoremap <leader>sv <C-w>v

" Buffer switching
nnoremap <leader>] :bnext<CR>
nnoremap <leader>[ :bprev<CR>
nnoremap <leader>c :bdelete<CR>

" Clear search highlight
nnoremap <leader>nl :nohlsearch<CR>

" Keep selection after indent in visual mode
vnoremap < <gv
vnoremap > >gv

nnoremap <leader>e :Lex<CR>

" ========== Native fuzzy find (replaces fzf/ctrlp) ==========
set path+=**                  " Recursive :find search
set wildignore+=*/node_modules/*,*/.git/*,*.pyc,*.o
