-- :find searches the whole tree under the cwd (:find foo<Tab>)
vim.opt.path:append("**")
-- netrw (:Ex, :Lex side panel): tree view, no help banner
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3

-- netrw refresh on \r, which leaves ctrl-l for switching windows
vim.keymap.set('n', '<leader>r', '<Plug>NetrwRefresh', { silent = true })
-- clear search highlighting
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
-- switch between windows with ctrl
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to lower window' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to upper window' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })
