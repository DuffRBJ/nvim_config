-- nvim/lua/plugins/lsp.lua

-- 1. Mason: installs the server programs. Must come before mason-lspconfig.
require("mason").setup()


-- 2. Server-specific settings (optional; only for servers you want to tweak).
--    nvim-lspconfig already provides working defaults for each server.
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } }, -- stop "undefined global vim" warnings
      workspace = {
        library = { vim.env.VIMRUNTIME },     -- know about Neovim's own Lua API
        checkThirdParty = false,
      },
    },
  },
})

vim.lsp.config("basedpyright", {
  settings = {
    python = {},                       -- pythonPath gets filled in by before_init below
    basedpyright = {
      disableOrganizeImports = true,   -- Ruff handles import sorting
      analysis = {
        typeCheckingMode = "standard", -- pyright-level strictness; the default is much pickier
      },
    },
  },
  -- Use the shared ~/.venvs/nvim environment for now.
  -- If a project ever gets its own .venv, that one is used instead.
  before_init = function(_, config)
    local py = vim.fn.expand("~/.venvs/nvim/bin/python")
    local project_py = config.root_dir and (config.root_dir .. "/.venv/bin/python")
    if project_py and vim.uv.fs_stat(project_py) then
      py = project_py
    end
    config.settings.python.pythonPath = py
  end,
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
--    vim.lsp.enable() everything Mason has installed (except excluded ones).
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls", "basedpyright", "ruff", "bashls", "jsonls" },
  automatic_enable = {
    exclude = { "pyright" }, -- replaced by basedpyright
  },
})


-- 4. How diagnostics (errors/warnings) are displayed.
vim.diagnostic.config({
  virtual_text = true, -- inline messages at end of line (off by default since 0.11)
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

    -- Ruff and basedpyright both offer hover; keep basedpyright's richer one
    if client and client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end
  end,
})

