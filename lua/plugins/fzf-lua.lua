return {
  "ibhagwan/fzf-lua",
  config = function()
    local rg_ignore = "-g '!.git/' -g '!**/node_modules/**' -g '!vendor/**' -g '!**/public/**'"
    require("fzf-lua").setup({
      files = {
        rg_opts = "--color=never --files --hidden --follow " .. rg_ignore,
      },
      grep = {
        rg_opts = "--color=never --no-heading --with-filename --line-number --column --smart-case --hidden --follow "
          .. rg_ignore,
      },
      winopts = {
        height = 0.66,
        width = 1,
        row = 1,
      },
    })
    vim.keymap.set("n", "<c-f>", ":FzfLua files<cr>")
    vim.keymap.set("n", "<c-g>", ":FzfLua live_grep<cr>")
    vim.keymap.set("n", "<c-b>", ":FzfLua buffers<cr>")
  end,
}
