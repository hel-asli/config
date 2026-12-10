" Plain Vim companion config.
" The real editor config lives in ~/config/nvim-config (LazyVim) and is
" installed to ~/.config/nvim. Keep this one lightweight: plugin management,
" LSP and the full theme set belong to lazy.nvim, not vim-plug.

set nocompatible
filetype plugin indent on
syntax enable

" Editing - mirrors nvim-config/LazyVim defaults -------------------------------
set number
set norelativenumber          " nvim-config explicitly disables relative numbers
set cursorline
set nowrap
set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab
set smartindent
set ignorecase
set smartcase
set incsearch
set clipboard=unnamedplus
set scrolloff=4
set signcolumn=yes
set undofile
set timeoutlen=300
set mouse=a
let mapleader = " "
let maplocalleader = "\\"

" Colors - same idea as nvim-config/lua/plugins/theme.lua ----------------------
if has('termguicolors')
  set termguicolors
endif
" everforest is Neovim-only here; catppuccin (available in plain Vim) is the
" fallback and is also part of nvim-config/lua/plugins/all-themes.lua.
silent! colorscheme everforest
if !exists('g:colors_name') || g:colors_name !=# 'everforest'
  silent! colorscheme catppuccin
endif

" Transparency - mirrors nvim-config/plugin/after/transparency.lua -------------
if exists('g:colors_name')
  hi Normal guibg=NONE ctermbg=NONE
  hi NormalNC guibg=NONE ctermbg=NONE
  hi SignColumn guibg=NONE ctermbg=NONE
  hi EndOfBuffer guibg=NONE ctermbg=NONE
  hi FoldColumn guibg=NONE ctermbg=NONE
endif

" Navigation - Neovim uses Neo-tree / toggleterm, Vim uses netrw / :terminal ----
let g:netrw_banner = 0
let g:netrw_liststyle = 3
nnoremap <silent> <leader>e :Explore<CR>
nnoremap <silent> <leader>pv :Explore<CR>
nnoremap <silent> <C-d> :Lex<CR>
nnoremap <silent> <C-t> :terminal<CR>
