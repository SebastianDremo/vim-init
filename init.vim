inoremap jk <ESC>

filetype indent plugin on
syntax enable

let mapleader=" "
set mouse=a
set autoindent expandtab tabstop=2 shiftwidth=2
set number

call plug#begin()
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'windwp/nvim-autopairs'
Plug 'rebelot/kanagawa.nvim'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'neovim/nvim-lspconfig'
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/vim-vsnip'
Plug 'abecodes/tabout.nvim', {'after': ['nvim-cmp', 'nvim-treesitter']}
call plug#end()

let g:kanagawa_transparent = v:true
colorscheme kanagawa

"mason config in lua
lua << EOF
require("mason").setup()
require('nvim-autopairs').setup{}
require("mason-lspconfig").setup({
  ensure_installed = { "pyright", "gopls", "omnisharp", "clangd"},
  handlers = {
    function(server_name)
      require("lspconfig")[server_name].setup {}
    end,
  }
})

local cmp = require'cmp'

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn["vsnip#anonymous"](args.body)
    end,
  },
  sources = {
    { name = 'nvim_lsp' },
    { name = 'buffer' },
    { name = 'path' },
  },
  mapping = {
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-n>'] = cmp.mapping.select_next_item(),
    ['<C-p>'] = cmp.mapping.select_prev_item(),
    ['<Tab>'] = cmp.mapping.confirm({ select = true }),
  }
})

require('tabout').setup {
  tabkey = '<Tab>',
  backwards_tabkey = '<S-Tab>',
  act_as_tab = true,
  enable_backward = true,
  completion = false,
  ignore_beginning = true,
  exclude = {}
}
EOF

"keymaps 
nnoremap <silent> <leader>o :FZF<CR>
nnoremap <silent> <leader>f :Rg<CR>

nnoremap gd <cmd>lua vim.lsp.buf.definition()<CR>
nnoremap gr <cmd>lua vim.lsp.buf.references()<CR>
nnoremap K  <cmd>lua vim.lsp.buf.hover()<CR>
nnoremap gy <cmd>lua vim.diagnostic.open_float()<CR>
