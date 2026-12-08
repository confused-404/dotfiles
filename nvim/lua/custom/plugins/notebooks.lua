vim.pack.add { 'https://github.com/ajbucci/ipynb.nvim' }
require('ipynb').setup {}

-- A notebook passed on the command line needs its parser before BufReadCmd.
if not vim.treesitter.language.add 'ipynb' then
  require('nvim-treesitter').install('ipynb'):wait(60000)
end
