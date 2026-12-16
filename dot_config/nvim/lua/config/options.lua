-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.filetype.add({
  pattern = {
    [".*%.blade%.php"] = "blade",
  },
})

-- Set to "intelephense" to use intelephense instead of phpactor.
vim.g.lazyvim_php_lsp = "intelephense"

vim.o.laststatus = 0

-- Set global variable for oil.nvim details
vim.g.oil_details = false

-- System clipboard: the built-in wl-clipboard provider, except that paste
-- gives up after 2 s. On GNOME (no data-control protocol) wl-paste can wait
-- forever for focus, and nvim waits on it: the pane stops taking keys.
-- Copy runs in the background and can't block.
vim.g.clipboard = {
  name = "wl-clipboard (paste timeout)",
  copy = {
    ["+"] = { "wl-copy", "--type", "text/plain" },
    ["*"] = { "wl-copy", "--primary", "--type", "text/plain" },
  },
  paste = {
    ["+"] = { "timeout", "2", "wl-paste", "--no-newline" },
    ["*"] = { "timeout", "2", "wl-paste", "--no-newline", "--primary" },
  },
  cache_enabled = 0,
}
