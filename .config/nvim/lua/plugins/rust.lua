return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    opts = { ensure_installed = { "rust" } },
  },
  {
    "mrcjkb/rustaceanvim",
    version = "^6", -- Recommended
    init = function()
      -- Configure rustaceanvim here
      vim.g.rustaceanvim = {
        -- Plugin configuration
        tools = {},
        -- LSP configuration
        server = {
          on_attach = function(client, bufnr)
            -- you can also put keymaps in here
            --
            -- Enable inlay hints for the current buffer
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
          end,
          default_settings = {
            -- rust-analyzer language server configuration
            ["rust-analyzer"] = {
              inlayHints = {
                -- typeHints = { enable = true },
                -- parameterHints = { enable = true },
                -- Other inlay hint settings can be added here
                typeHints = { enable = true },
                parameterHints = { enable = true },
                chainingHints = { enable = true },
                closureReturnTypeHints = { enable = true },
                lifetimeElisionHints = { enable = true },
              },
              completion = {
                autoimport = {
                  enable = true,
                },
              },
            },
          },
        },
        -- DAP configuration
        dap = {},
      }
    end,
    lazy = false, -- This plugin is already lazy
  },
  {
    "rust-lang/rust.vim",
    enable = false,
    ft = "rust",
    lazy = false,
    init = function()
      vim.g.rustfmt_autosave = 1
    end,
  },
  {
    "ASoldo/rust-lifetimes.nvim",
    ft = "rust",
    config = function()
      local ok, mod = pcall(require, "rust_lifetimes")
      if ok and type(mod.setup) == "function" then
        mod.setup()
      else
        vim.notify("rust-lifetimes.nvim: require('rust_lifetimes') failed", vim.log.levels.ERROR)
        return
      end
      vim.schedule(function()
        local buf = vim.api.nvim_get_current_buf()
        if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype == "rust" then
          pcall(vim.cmd.RustLifetimesRefresh)
        end
      end)
    end,
  },
}
