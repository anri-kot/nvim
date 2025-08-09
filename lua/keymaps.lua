-- common options
local opts = {
    noremap = true,        -- non-recursive
    silent = true,         -- do not show message
}

--------------------
--   Normal Mode  --
--------------------

-- Better window navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)


-- Resize with arrows
-- delta: 2 lines
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', opts)
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', opts)
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', opts)

-- Clear search highlight
vim.keymap.set('n','<Esc><Esc>', ':noh<CR>', opts)

-- System clipboard
vim.keymap.set('n', '<Leader>y', '"+yy', { desc = 'Yank line to clipboard' })
vim.keymap.set("v", "<Leader>y", '"+y', { desc = "Yank selection to clipboard" })
vim.keymap.set("n", "<Leader>p", '"+p', { desc = "Paste from clipboard" })
vim.keymap.set("v", "<Leader>p", '"+p', { desc = "Paste from clipboard" })
vim.keymap.set("n", "<Leader>d", '"+dd', { desc = "Cut line to clipboard" })

--------------------
--- Visual Mode  ---
--------------------


-- Hint: start visual mode with the same area as the previous area and the same mode
vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)

-------------------
--- Insert Mode ---
-------------------

-- Exit from insert mode by Esc in Terminal
vim.keymap.set('t', '<esc>', [[<C-\><C-n>]])
