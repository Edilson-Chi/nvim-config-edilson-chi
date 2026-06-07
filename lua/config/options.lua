vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 6
vim.opt.wrap = false
vim.opt.updatetime = 250

vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✘",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.INFO] = " ",
      [vim.diagnostic.severity.HINT] = " ",
    },
  },

  underline = true,
  virtual_text = {
    current_line = true,
  },
  virtual_lines = false,
  severity_sort = true,
  update_in_insert = false,
})
