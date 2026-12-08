vim.pack.add { 'https://github.com/folke/snacks.nvim', 'https://github.com/ajbucci/ipynb.nvim' }
require('snacks').setup { image = { enabled = true } }
require('ipynb').setup {}

-- A notebook passed on the command line needs its parser before BufReadCmd.
if not vim.treesitter.language.add 'ipynb' then
  require('nvim-treesitter').install('ipynb'):wait(60000)
end
