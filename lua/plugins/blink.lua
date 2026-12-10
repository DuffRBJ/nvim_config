-- lua/plugins/blink.lua
require("blink.cmp").setup({
  -- Keys. "default" preset:
  --   <C-y> accept · <C-n>/<C-p> next/prev · <C-space> open menu / docs
  --   <C-e> close  · <C-b>/<C-f> scroll docs · <Tab>/<S-Tab> jump in snippets
  keymap = { preset = "default" },

  appearance = {
    nerd_font_variant = "mono",   -- icon spacing; "normal" if icons look misaligned
  },

  completion = {
    documentation = {
      auto_show = true,           -- show docs for the selected item automatically
      auto_show_delay_ms = 300,
    },
    menu = { border = "rounded" },
  },

  -- Where suggestions come from, in priority order
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },

  -- Function signature popup while typing arguments
  signature = { enabled = true },

  -- Use the fast Rust matcher; warn (instead of failing) if the binary is missing
  fuzzy = { implementation = "prefer_rust_with_warning" },
})

-- Tell language servers that blink can handle extra completion features
-- (snippets in completions, auto-imports, etc.). Applies to every server.
vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})
