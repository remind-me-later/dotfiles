-- :find searches the whole tree under the cwd (:find foo<Tab>)
vim.opt.path:append("**")
-- netrw (:Ex, :Lex side panel): tree view, no help banner
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3

vim.keymap.set('n', '<C-r>', '<Plug>NetrwRefresh', { silent = true })
-- switch between windows with ctrl
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to lower window' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to upper window' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })
