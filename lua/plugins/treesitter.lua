
local treesitter=require('nvim-treesitter')
-- lua/plugins/treesitter.lua

------------------------------------------------------------
-- Parsers
------------------------------------------------------------
-- Installs any that are missing (needs the tree-sitter CLI and a C compiler).
-- Replaces the old `ensure_installed`. There is no `auto_install` on main:
-- just add languages to this list as you need them.
treesitter.install({
  "lua", "vim", "vimdoc", "query",
  "python", "bash", "json",
  "markdown", "markdown_inline",
})

------------------------------------------------------------
-- Highlighting + indentation
------------------------------------------------------------
-- Replaces `highlight = { enable = true }` and `indent = { enable = true }`.
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    -- Let vimtex handle LaTeX with its own syntax highlighting
    if vim.bo[ev.buf].filetype == "tex" then return end

    if pcall(vim.treesitter.start, ev.buf) then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

------------------------------------------------------------
-- Keep parsers in sync when vim.pack updates the plugin
-- (replaces `build = ":TSUpdate"`)
------------------------------------------------------------
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      vim.cmd("TSUpdate")
    end
  end,
})

------------------------------------------------------------
-- Context: sticky header showing the current function/class
------------------------------------------------------------
require("treesitter-context").setup({
  max_lines = 3,  -- optional; the plugin works without this setup call
})


require("nvim-treesitter-textobjects").setup({
  select = { lookahead = true },
  move = { set_jumps = true },  -- moves are added to the jumplist, so <C-o> goes back
})

local select = require("nvim-treesitter-textobjects.select")
local function sel(keys, capture)
  vim.keymap.set({ "x", "o" }, keys, function()
    select.select_textobject(capture, "textobjects")
  end, { desc = "Select " .. capture })
end

sel("af", "@function.outer")
sel("if", "@function.inner")
sel("ac", "@class.outer")
sel("ic", "@class.inner")
sel("aa", "@parameter.outer")
sel("ia", "@parameter.inner")
