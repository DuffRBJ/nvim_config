

local map = vim.keymap.set

--Explorer
map("n", "<leader>cd", vim.cmd.Ex)

--Exit terminal mode
map('t', '<Esc>', [[<C-\><C-n>]], { desc = 'Exit terminal mode' })

--create new tab
map("n", "<leader>tt", "<cmd>tabnew<CR>")

--open neovim default undotree
map("n", "<leader>u", vim.cmd.Undotree, { desc = 'Toggle undo tree'})


--Telescope--
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
-------------
