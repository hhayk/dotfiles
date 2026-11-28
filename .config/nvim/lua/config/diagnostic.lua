vim.diagnostic.config({
  virtual_text = {
    prefix = "■", -- Could be '■', 'u', '>', '●', or ''
    spacing = 2,
    source = "if_many",
    format = function(diagnostic)
      return string.format("%s (%s)", diagnostic.message, diagnostic.source)
    end,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✘",
      [vim.diagnostic.severity.WARN] = "▲",
      [vim.diagnostic.severity.HINT] = "⚑",
      [vim.diagnostic.severity.INFO] = "ℹ",
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "double",
    prefix = "",
    source = true,
    wrap = false,
    focusable = false,
  },
})
