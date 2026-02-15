local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { import = "plugins" },
    -- {
    --   "maxmx03/solarized.nvim",
    --   lazy = false,
    --   priority = 1000,
    --   opts = { transparent = { enabled = true } },
    --   config = function(_, opts)
    --     vim.o.termguicolors = true
    --     vim.o.background = "dark"
    --     require("solarized").setup(opts)
    --     vim.cmd.colorscheme("solarized")
    --   end,
    -- },
    {
      "ellisonleao/gruvbox.nvim",
      priority = 1000,
      config = function()
        vim.o.background = "dark"
        vim.cmd.colorscheme("gruvbox")
        vim.cmd("hi Normal guibg=#1d2021")
        vim.cmd("hi NormalFLoat guibg=None")
        vim.cmd("hi SignColumn guibg=None")
        vim.cmd("hi WinSeparator guibg=None guifg=#292929")
        vim.cmd("hi FzfLuaBorder guifg=#E7D7AD")
        vim.cmd("hi OilDir guifg=#83a598")
      end,
    },
    {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      config = function()
        local configs = require("nvim-treesitter.configs")
        configs.setup({
          auto_install = true,
          sync_install = false,
          highlight = { enable = true },
          indent = { enable = true },
        })
      end,
    },
  },
  checker = {
    enabled = true,
    notify = false,
  },
  change_detection = {
    enabled = true,
    notify = false,
  },
})
