set nocompatible            " disable compatibility to old-time vi
filetype plugin on          " enable file type detection
set tabstop=4               " number of columns occupied by a tab 
set softtabstop=4           " see multiple spaces as tabstops so <BS> does the right thing
set expandtab               " converts tabs to white space
set shiftwidth=4            " width for autoindents
set number                  " add line numbers
set ignorecase              " case insensitive 
set smartcase               " when searching, make it case sensitive if using caps
set hlsearch                " highlight search 
syntax on                   " activate syntax highlighting
set autoindent              " indent a new line the same amount as the line just typed
set cursorline              " set a visual help for which line is selected
set wildmenu                " Activate the menu at the bottom of the interface (used for file name display)
set showmatch               " show matching 
set mouse=v                 " middle-click paste with 
set incsearch               " incremental search
syntax on                   " syntax highlighting
set mouse=a                 " enable mouse click
set clipboard=unnamedplus   " using system clipboard
set backspace=indent,eol,start    " Always working backspace
set laststatus=2            " Name of the file in the editor
set statusline+=%F
