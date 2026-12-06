--nvim/lua/plugins/lsp.lua
--


-- 1. Mason: installs the server programs. Must come before mason-lspconfig.
require("mason").setup()



-- 2. Server-specific settings (optional; only for servers you want to tweak).
--    nvim-lspconfig already provides working defaults for each server.
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },  -- stop "undefined global vim" warnings
      workspace = {
        library = { vim.env.VIMRUNTIME },      -- know about Neovim's own Lua API
        checkThirdParty = false,
      },
    },
  },
})


vim.lsp.config("pyright", {
    settings = {
	python = {
	    pythonPath = vim.fn.expand("~/.venvs/nvim/bin/python"),
		  },
	      },
  })

vim.lsp.config("jsonls", {
  settings = {
    json = {
      schemas = require("schemastore").json.schemas(),
      validate = { enable = true },
    },
  },
})


-- 3. mason-lspconfig: install these servers automatically, and
--    vim.lsp.enable() everything Mason has installed.
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls", "pyright", "bashls", "jsonls"},
})


-- 4. How diagnostics (errors/warnings) are displayed.
vim.diagnostic.config({
  virtual_text = true,       -- inline messages at end of line (off by default since 0.11)
  severity_sort = true,
  float = { border = "rounded" },
})


-- 5. Things to do whenever a server attaches to a buffer.
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local opts = { buffer = ev.buf }

    -- Extra keymaps on top of Neovim's built-in LSP defaults
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "<leader>f", function() vim.lsp.buf.format() end, opts)
    vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)

    -- Built-in completion menu as you type (skip this if you use blink.cmp or nvim-cmp)
    --if client and client:supports_method("textDocument/completion") then
    --  vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
   -- end
  end,
})
