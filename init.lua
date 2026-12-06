vim.loader.enable()
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require('config.options')


---ALIASES------
local autocmd = vim.api.nvim_create_autocmd
-----------------------------------
-----------------------------------

--redundant?
--vim.cmd("syntax enable")


-- python virtual environment. Should fix to not be global at some point.
vim.g.python3_host_prog = vim.fn.expand("~/.venvs/nvim/bin/python")


-----------Some vimtex settings-------------
--------------------------------------------
vim.g.vimtex_flavor = "latex"
vim.g.tex_flavor = "latex"

vim.g.vimtex_view_method = "zathura_simple"
--vim.g.vimtex_view_zathura_options = "-reuse-instance"

vim.g.vimtex_view_general_viewer = "zathura"
--do  'cmd.exe /D /c start "" "C:\\Program Files\\SumatraPDF\\SumatraPDF.exe"'

--vim.g.vimtex_view_general_options=  '-reuse-instance -forward-search @tex @line @pdf'
vim.g.vimtex_view_general_options = "--synctex-forward @line:1:@tex @pdf"


--for Ultisnips to refresh snippets after editing so it is possible to use them immediately
vim.keymap.set("n", "<leader>u", function()
  vim.fn["UltiSnips#RefreshSnippets"]()
  vim.notify("UltiSnips snippets refreshed")
end, { desc = "UltiSnips: Refresh snippets" })

vim.g.UltiSnipsExpandTrigger = "<C-j>"
vim.g.UltiSnipsJumpForwardTrigger = "<C-j>"
vim.g.UltiSnipsJumpBackwardTrigger = "<C-k>"
vim.g.UltiSnipsSnippetDirectories = {

    vim.fn.expand("~/.config/nvim/UltiSnips"),
}
--------------------------------------------------
--------------------------------------------------











--local hooks = function(ev)
--	local name, kind = ev.data.spec.name, ev.data.kind
--	if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
--		vim.system({ 'make' }, { cwd = ev.data.path }):wait()
--	end
--end
--vim.api.nvim_create_autocmd('PackChanged', { callback = hooks })



vim.pack.add({
	--  "https://github.com/EdenEast/nightfox.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons", -- dependency for lualine
	"https://github.com/folke/tokyonight.nvim", --for tokyonight highlighting
	"https://github.com/nvim-lualine/lualine.nvim",  --dependencies: nvim-web-devicons
	"https://github.com/akinsho/toggleterm.nvim", --for controling terminal splits and such
	--Telescope--
	"https://github.com/nvim-lua/plenary.nvim",      --dependency for telescope
	"https://github.com/nvim-telescope/telescope.nvim", --dependencies: plenary
	"https://github.com/nvim-telescope/telescope-fzf-native.nvim",
	-- Treesitter --
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter",             version = "master" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
	{ src = "https://github.com/ThePrimeagen/harpoon",                        version = "harpoon2" },
	"https://github.com//nvim-treesitter/nvim-treesitter-context",
	--LATEX
	"https://github.com/lervag/vimtex",
	"https://github.com/sirver/ultisnips",
	--MAYBE??--
	"https://github.com/ojroques/vim-oscyank", --For ssh tunnelling and copying to clipboard
	"https://github.com/tpope/vim-fugitive", -- Git plugin
	--LSP and autocompletion-
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
	"https://github.com/rafamadriz/friendly-snippets", --optional snippets for blink.cmp
	"https://github.com/b0o/SchemaStore.nvim", --extra schemas for .JSON
})




require("plugins.harpoon")
require("plugins.telescope")
require("plugins.lsp")
require("blink.cmp").setup({
  keymap = { preset = "default" },   -- <C-y> accepts, <C-n>/<C-p> move, <C-space> opens
  fuzzy = { implementation = "prefer_rust_with_warning" },
})

require('config.keybinds')


------------color scheme------------
-----------------------------------
--vim.cmd.colorscheme("nordfox")
vim.cmd.colorscheme("tokyonight")

require("lualine").setup({ opts = { theme = 'tokyonight' } })
--------------------------------
--------------------------------



--To create a resuable terminal when using python----------	
----------------------------------------------------------

local Terminal = require("toggleterm.terminal").Terminal

local pyterm = Terminal:new({
  direction = "horizontal",
  close_on_exit = false,
})

function RunPython(file)
  --pyterm:toggle()         -- open if closed, reuse if open
  pyterm:send("clear", true)
  pyterm:send(vim.g.python3_host_prog .." " .. file, true) -- send command

end

--open python terminal
vim.keymap.set("n", "<leader>tp", function()
   pyterm:toggle()
   vim.cmd("stopinsert | wincmd p")
   -- vim.cmd("belowright split | terminal ~/.venvs/nvim/bin/python %")
end)
vim.keymap.set("n", "<leader>rp", function()
    vim.cmd("w")
    RunPython(vim.fn.expand("%:p"))
   -- vim.cmd("belowright split | terminal ~/.venvs/nvim/bin/python %")
end)
-----------------------------------------------------
-----------------------------------------------------










