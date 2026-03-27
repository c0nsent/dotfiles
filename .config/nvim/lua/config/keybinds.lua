vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.keymap.set('n', '<leader>cd', vim.cmd.Ex)

vim.keymap.set('n', '<Esc>', vim.cmd.nohlsearch)

local modes = {'n', 'i', 'v', 'o', 't', 's', 'x'}
local arrows = {'<Up>', '<Down>', '<Left>', '<Right>'}

for _, mode in ipairs(modes) do
    for _, key in ipairs(arrows) do
        vim.keymap.set(mode, key, '<Nop>', { noremap = true, silent = true })
    end
end

local enabledModes = { 'i', 'c', 'o', 't', 's', 'x'}

for _, mode in ipairs(enabledModes) do
    vim.keymap.set(mode, '<A-h>', '<Left>',  { noremap = true, silent = true })
    vim.keymap.set(mode, '<A-j>', '<Down>',  { noremap = true, silent = true })
    vim.keymap.set(mode, '<A-k>', '<Up>',    { noremap = true, silent = true })
    vim.keymap.set(mode, '<A-l>', '<Right>', { noremap = true, silent = true })
end
