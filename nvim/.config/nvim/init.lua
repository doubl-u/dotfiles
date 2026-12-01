-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

vim.opt.wrap = true -- Enable wrapping
vim.opt.linebreak = true -- Wrap long lines at a character in 'breakat' (like a space) rather than mid-word
vim.opt.breakindent = true -- Preserve the indentation level of the wrapped line
