return {
  "stevearc/conform.nvim",
  opts = {},
  init = function() vim.o.formatexpr = "v:lua.require'conform'.formatexpr()" end,
  config = function()
    require("conform").setup({
      formatters = {
        php_cs_fixer = {
          command = "php-cs-fixer",
          args = { "fix", "$FILENAME" },
          stdin = false,
          env = {
            PHP_CS_FIXER_IGNORE_ENV = true,
          },
        },
        php_cs_fixer_wp = {
          command = "php-cs-fixer",
          args = { "fix", "--rules=@PSR12", "$FILENAME" },
          stdin = false,
          env = {
            PHP_CS_FIXER_IGNORE_ENV = true,
          },
        },
      },
      formatters_by_ft = {
        lua = {
          "stylua",
        },
        javascript = {
          "prettier",
          stop_after_first = true,
        },
        html = {
          "prettier",
        },
        css = {
          "prettier",
        },
        blade = {
          "pint",
        },
        -- php = { "php_cs_fixer" },
        -- php = { "phpcbf" },
        php = function(bufnr)
          if
            vim.fn.filereadable(vim.fn.getcwd() .. "/wp-config.php") == 1
            or vim.fn.filereadable(vim.fn.getcwd() .. "/wp-content") == 1
            or vim.fn.filereadable(vim.fn.getcwd() .. "/.wp") == 1
          then
            return { "phpcbf" }
          elseif vim.fn.filereadable(vim.fn.getcwd() .. "/artisan") == 1 then
            return { "pint" }
          else
            return { "php_cs_fixer" }
          end
        end,
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
      },
      default_format_opts = {
        lsp_format = "fallback",
      },
    })

    vim.keymap.set({
      "n",
      "v",
    }, "<leader>f", function()
      require("conform").format({
        async = false,
      })
    end)
  end,
}
