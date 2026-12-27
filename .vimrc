set number
set relativenumber
set nowrap
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent
set ignorecase
set smartcase
syntax on

let mapleader = " "

call plug#begin()

Plug 'vim-fuzzbox/fuzzbox.vim'
Plug 'preservim/nerdtree'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-sensible'
Plug 'sheerun/vim-polyglot'

call plug#end()

nnoremap <C-t> :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFind<CR>
nnoremap <Leader>sf :FuzzyFiles<CR>
nnoremap <Leader>sg :FuzzyGrep<CR>
nnoremap <Leader>r :source ~/.vimrc<CR>
