vim.diagnostic.config({
  virtual_text = false,
  signs = true,
  update_in_insert = false,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local remap = function(mode, lhs, rhs) vim.keymap.set(mode, lhs, rhs, { buffer = args.buf }) end
    remap("n", "gd", vim.lsp.buf.definition)
    remap("n", "K", vim.lsp.buf.hover)
    remap("n", "<leader>rn", vim.lsp.buf.rename)
    remap("n", "<leader>ca", vim.lsp.buf.code_action)
    remap("n", "<leader>dd", vim.diagnostic.open_float)
    remap("n", "<leader>dl", vim.diagnostic.setloclist)
    remap("n", "K", vim.lsp.buf.hover)
    remap("n", "<leader>rn", vim.lsp.buf.rename)
    remap("n", "<leader>ca", vim.lsp.buf.code_action)
    remap("n", "<leader>dd", vim.diagnostic.open_float)
    remap("n", "<leader>dl", vim.diagnostic.setloclist)
  end,
})

local lsp_configs = {
  clang = {
    cmd = {
      "clangd",
      "--background-index",
      "--suggest-missing-includes",
      "--clang-tidy",
      "--completion-style=detailed",
      "--log=verbose",
      "--offset-encoding=utf-8",
      "--j=8",
    },
    filetypes = { "c", "cpp", "objc", "objcpp" },
    root_dir = vim.fs.dirname(vim.fs.find({ "compile_commands.json", ".git", "Makefile" }, { upward = true })[1])
      or vim.fn.getcwd(),
  },

  phpactor = {
    cmd = {
      "phpactor",
      "language-server",
    },
    filetypes = { "php" },
    root_dir = vim.fs.dirname(vim.fs.find({ ".git", "composer.json", ".phpactor.yml" }, { upward = true })[1]),
    init_options = {
      ["language_server_phpstan.enabled"] = false,
      ["language_server_psalm.enabled"] = false,
      ["php_code_sniffer.enabled"] = true,
      ["php_code_sniffer.bin"] = "/home/adrian/.config/composer/vendor/bin/phpcs",
      ["php_code_sniffer.args"] = {
        "--report=json",
        "--no-cache",
        "-q",
      },
    },
  },

  lua_ls = {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_dir = vim.fs.dirname(vim.fs.find({ "compile_commands.json", ".git", "Makefile" }, { upward = true })[1])
      or vim.fn.getcwd(),

    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" },
        },
        workspace = {
          library = vim.api.nvim_get_runtime_file("", true),
        },
        telemetry = {
          enable = false,
        },
      },
    },
  },

  emmet_ls = {
    cmd = {
      "emmet-language-server",
      "--stdio",
    },
    filetypes = { "blade", "html", "svelte" },
    root_dir = vim.fs.dirname(vim.fs.find({ "compile_commands.json", ".git", "Makefile" }, { upward = true })[1])
      or vim.fn.getcwd(),
  },
  svelte_language_server = {
    cmd = {
      "svelteserver",
      "--stdio",
    },
    filetypes = { "svelte" },
    root_dir = vim.fs.dirname(vim.fs.find({ "app.html" }, { upward = true })[1]) or vim.fn.getcwd(),
  },
  ts_ls = {
    cmd = { "typescript-language-server", "--stdio" },
    filetypes = { "javascript", "javascriptreact" },
    root_dir = vim.fs.dirname(vim.fs.find({ "package.json", "jsconfig.json" }, { upward = true })[1])
      or vim.fn.getcwd(),
    settings = {
      typescript = {
        checkJs = true,
        jsdoc = { diagnostics = { enable = true } },
      },
      javascript = {
        format = {
          semicolons = "insert",
        },
        suggest = {
          autoImports = true,
          completeFunctionCalls = true,
        },
        preferences = {
          importModuleSpecifier = "relative",
          importModuleSpecifierEnding = "js",
          quoteStyle = "single",
          jsxAttributeCompletionStyle = "braces",
        },
        inlayHints = {
          includeInlayParameterNameHints = "none",
          includeInlayVariableTypeHints = true,
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayPropertyDeclarationTypeHints = true,
        },
        implicitProjectConfig = {
          checkJs = true,
          strictNullChecks = true,
        },
      },
    },
  },
}

local function start_lsp_for_ft(ft)
  for lsp_name, config in pairs(lsp_configs) do
    if vim.tbl_contains(config.filetypes, ft) then
      local clients = vim.lsp.get_clients({ bufnr = 0, name = lsp_name })
      if #clients > 0 then return end
      vim.lsp.start({
        name = lsp_name,
        cmd = config.cmd,
        root_dir = config.root_dir or vim.fn.getcwd(),
        on_attach = config.on_attach,
        on_init = config.on_init,
        init_options = config.init_options,
        settings = config.settings,
      })
    end
  end
end

local all_ft = {}
for _, config in pairs(lsp_configs) do
  for _, ft in ipairs(config.filetypes) do
    if not vim.tbl_contains(all_ft, ft) then table.insert(all_ft, ft) end
  end
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = all_ft,
  callback = function(args) start_lsp_for_ft(args.match) end,
})
