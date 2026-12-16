require "nvchad.options"

local opt = vim.opt
local g = vim.g

-- basics
opt.wrap = false
opt.cursorline = true
opt.shell = "fish"
opt.wildignore:remove "*/tmp/*"
opt.background = "dark"
opt.termguicolors = true

-- history
opt.history = 1000

-- grep
opt.grepprg = "rg --vimgrep --no-heading"
opt.grepformat = "%f:%l:%c:%m,%f:%l:%m"

-- python
g.loaded_python3_provider = 1
local pyenv_root = os.getenv "PYENV_ROOT"
if pyenv_root then
  g.python3_host_prog = pyenv_root .. "/versions/neovim/bin/python"
end

vim.cmd "runtime! plugin/gzip.vim"
