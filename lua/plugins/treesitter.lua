
local treesitter=require('nvim-treesitter')

treesitter:setup({
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			local configs = require("nvim-treesitter.configs")

			configs.setup({
				-- Languages to install immediately
				ensure_installed = { "lua", "vim", "python" },

				-- Automatically install missing parsers when entering a buffer
				auto_install = true,

				highlight = {
					enable = true, -- Enable Treesitter-based highlighting
				},
				indent = {
					enable = true, -- Better indentation
				},
			})
		end
	},
})
