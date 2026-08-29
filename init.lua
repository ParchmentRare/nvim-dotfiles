require("config.lazy")

vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.wo.relativenumber = true

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
-- show underline for diagnostics
vim.diagnostic.config({
  underline = true,      -- enable underline
  virtual_text = false,  -- optional: disable inline text
  signs = true,          -- gutter signs
  update_in_insert = true, -- don't update while in insert mode
  severity_sort = true,
})

-- pass on_attach when setting up each server (or via lspconfig.setup handlers)

