" my .vimrc first configured 4/25/2024

set clipboard=unnamedplus
set number
set hlsearch
set ignorecase
set incsearch
set noswapfile
set mouse=a

if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()
Plug 'dense-analysis/ale'
Plug 'rust-lang/rust.vim'
Plug 'terryma/vim-smooth-scroll'
Plug 'ap/vim-css-color'
Plug 'tpope/vim-fugitive'
Plug 'itchyny/lightline.vim'
Plug 'tpope/vim-eunuch'
Plug 'preservim/nerdtree'
Plug 'sunegunn/vim-easy-align'
Plug 'fatih/vim-go'
call plug#end()

" rust.vim functionality
syntax enable
filetype plugin indent on

" lightline config
set laststatus=2
let g:lightline = {
	\'colorscheme': 'seoul256',
	\ }

let g:lightline.enable = {
	\'statusline': 1,
	\'tabline': 0,
	\ }



"keymaps
map ; :NERDTreeToggle<CR>
inoremap jk <ESC>

" Exit Vim if NERDTree is the only window remaining in the only tab.
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | call feedkeys(":quit\<CR>:\<BS>") | endif

" Start NERDTree. If a file is specified, move the cursor to its window.
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * NERDTree | if argc() > 0 || exists("s:std_in") | wincmd p | endif

" Open the existing NERDTree on each new tab.
autocmd BufWinEnter * if &buftype != 'quickfix' && getcmdwintype() == '' | silent NERDTreeMirror | endif


function! KubeLinterCallback(buffer, lines) abort
  let l:output = []
  for l:line in a:lines
    if l:line =~# 'check:'
      call add(l:output, {
      \ 'lnum': 1,
      \ 'text': l:line,
      \ 'type': 'W',
      \})
    endif
  endfor
  return l:output
endfunction

call ale#linter#Define('yaml', {
\ 'name': 'kubelinter',
\ 'executable': 'kube-linter',
\ 'command': 'kube-linter lint %t',
\ 'callback': 'KubeLinterCallback',
\})

let g:ale_linters = {
\ 'yaml': ['kubelinter'],
\}
