local set = vim.keymap.set

set("n", "<c-h>", "<c-w>h")
set("n", "<c-j>", "<c-w>j")
set("n", "<c-k>", "<c-w>k")
set("n", "<c-l>", "<c-w>l")

set("n", ";", ":")
set("n", ":", ";")
set("n", "<space>w", ":w!<cr>")
set("n", "<esc>", "<cmd>nohlsearch<cr>")
set("v", "<leader>y", '"+y')

-- prevent these from polluting the jumplist so "we can have harpoon at home" with <c-o> and <c-i>
set({ "x", "o", "n" }, "{", "<cmd>keepj normal!{<cr>", { noremap = true, silent = true })
set({ "x", "o", "n" }, "}", "<cmd>keepj normal!}<cr>", { noremap = true, silent = true })
set({ "x", "o", "n" }, "<c-d>", "<cmd>keepj normal!<c-d><cr>", { noremap = true, silent = true })
set({ "x", "o", "n" }, "<c-u>", "<cmd>keepj normal!<c-u><cr>", { noremap = true, silent = true })

set("n", "<leader>e", function() vim.cmd.args() end)

-- vim.keymap.set({ "n" }, "-", function()
--   local clients = vim.lsp.get_clients({ bufnr = vim.api.nvim_get_current_buf() })
--   local cwd = (#clients > 0 and clients[1].config and clients[1].config.root_dir) or vim.fn.expand("%:p:h")
--   require("fzf-lua").files({ cwd = cwd })
-- end, { noremap = true, silent = true })
vim.keymap.set({ "n" }, "-", ":Oil <cr>")
