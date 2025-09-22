-- Basic settings
vim.opt.number = true
vim.opt.wildmenu = true
vim.opt.shell = '/bin/bash'

-- Load vim-jetpack
vim.cmd('packadd vim-jetpack')

-- Plugin setup
require('jetpack.packer').startup(function(use)
  use {'tani/vim-jetpack', opt = true} -- bootstrap
  use 'https://github.com/dense-analysis/ale'
  use 'junegunn/fzf.vim'
  use {'junegunn/fzf', run = function() vim.fn['fzf#install']() end}
  use {'neoclide/coc.nvim', branch = 'release'}
  use {'neoclide/coc.nvim', branch = 'master', run = 'yarn install --frozen-lockfile'}
  use {'vlime/vlime', rtp = 'vim'}
  use {'dracula/vim', as = 'dracula'}
  use {'tpope/vim-fireplace', ft = 'clojure'}
  use 'ziglang/zig.vim'
  use 'rust-lang/rust.vim'
  use 'github/copilot.vim'
  use 'folke/tokyonight.nvim'
  use 'Julian/lean.nvim'
  use 'neovim/nvim-lspconfig'
  use 'nvim-lua/plenary.nvim'
  use 'andrewradev/switch.vim'
  
  -- Neo-tree file explorer
  use {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-tree/nvim-web-devicons',
      'MunifTanjim/nui.nvim'
    }
  }
  use 'nvim-tree/nvim-web-devicons'
  use 'MunifTanjim/nui.nvim'
end)

-- Colorscheme
vim.cmd('colorscheme tokyonight')

-- Neo-tree configuration (only load if plugin is installed)
local ok, neotree = pcall(require, 'neo-tree')
if ok then
  neotree.setup({
    filesystem = {
      window = {
        width = 30,
      }
    }
  })
end

-- Key mapping
vim.keymap.set('i', '<CR>', function()
  return vim.fn['coc#pum#visible']() == 1 and vim.fn['coc#pum#confirm']() or '<CR>'
end, {silent = true, expr = true})

-- Neo-tree key mapping
vim.keymap.set('n', '<C-n>', ':Neotree filesystem reveal left<CR>')
