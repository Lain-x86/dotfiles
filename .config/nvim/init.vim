call plug#begin()

" List your plugins here
Plug 'tpope/vim-sensible'
Plug 'ellisonleao/gruvbox.nvim'
Plug 'mason-org/mason.nvim'
Plug 'OXY2DEV/markview.nvim'
Plug 'nvim-lualine/lualine.nvim'
Plug 'windwp/nvim-autopairs'
Plug 'lervag/vimtex'
Plug 'neovim/nvim-lspconfig'
Plug 'nvim-treesitter/nvim-treesitter', { 'do': ':TSUpdate' }
Plug 'nvim-telescope/telescope.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'MunifTanjim/nui.nvim'
Plug 'nvim-tree/nvim-web-devicons'
Plug 'folke/snacks.nvim'
Plug 'nvim-neo-tree/neo-tree.nvim'

call plug#end()

set tabstop=4
set shiftwidth=4

" ## VimTeX config ## "

" This is necessary for VimTeX to load properly. The "indent" is optional.
" Note: Most plugin managers will do this automatically!
filetype plugin indent on

" This enables Vim's and neovim's syntax-related features. Without this, some
" VimTeX features will not work (see ":help vimtex-requirements" for more
" info).
" Note: Most plugin managers will do this automatically!
syntax enable

" Viewer options: One may configure the viewer either by specifying a built-in
" viewer method:
let g:vimtex_view_method = 'zathura'

" Or with a generic interface:
"let g:vimtex_view_general_viewer = 'okular'
"let g:vimtex_view_general_options = '--unique file:@pdf\#src:@line@tex'

" VimTeX uses latexmk as the default compiler backend. If you use it, which is
" strongly recommended, you probably don't need to configure anything. If you
" want another compiler backend, you can change it as follows. The list of
" supported backends and further explanation is provided in the documentation,
" see ":help vimtex-compiler".
let g:vimtex_compiler_method = 'latexmk'

" Most VimTeX mappings rely on localleader and this can be changed with the
" following line. The default is usually fine and is the symbol "\".
let maplocalleader = '\'

set background=dark
colorscheme gruvbox

lua << END
vim.diagnostic.config({ virtual_text = true })
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.clipboard = "unnamedplus"

require('lualine').setup {
    options = {
	theme = "gruvbox-material"
    }
  }
require("nvim-autopairs").setup {}

require('nvim-treesitter').setup {
  highlight = {
    enable = true,
  },
}

vim.api.nvim_create_autocmd('FileType', {
  pattern = "*",
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
END
