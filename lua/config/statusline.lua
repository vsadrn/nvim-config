local function space() return " " end
local function filepath()
  local fpath = vim.fn.fnamemodify(vim.fn.expand("%"), ":~:.:h")
  if fpath == "" or fpath == "." then return " " end
  return string.format("%%<%s/", fpath)
end

local function fname() return vim.fn.expand("%:t") .. "%m " or "" end

local icons = {
  ["bash"] = "",
  ["blade"] = "",
  ["c"] = "",
  ["config"] = "",
  ["cpp"] = "",
  ["css"] = "",
  ["csv"] = "",
  ["help"] = "󰋗",
  ["html"] = "",
  ["javascript"] = "",
  ["json"] = "󰘦",
  ["lua"] = "",
  ["makefile"] = "",
  ["markdown"] = "",
  ["php"] = "",
  ["sh"] = "",
  ["text"] = "",
  ["xml"] = "󰗀",
}

local function mode() return vim.api.nvim_get_mode().mode end
local function lsp()
  local clients = vim.lsp.get_clients({ bufnr = vim.api.nvim_get_current_buf() })
  local names = {}
  for _, client in ipairs(clients) do
    table.insert(names, client.name)
  end
  return #names > 0 and "[" .. table.concat(names, ", ") .. "]" or "No LSP"
end

local function filetype() return string.format(" %s ", icons[vim.bo.filetype] or vim.bo.filetype) end

local function lineinfo() return "%P %l:%c" end

local function git()
  local handle = io.popen("git branch --show-current 2>/dev/null")
  if not handle then return end
  local branch = handle:read("*a"):gsub("\n", "")

  return branch ~= "" and " 󰘬 " .. branch or "No git"
end

local function lsp_errors()
  local output = ""
  local bufnr = vim.api.nvim_get_current_buf()
  local errors = vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.ERROR })
  if #errors > 0 then output = output .. "  " .. tostring(#errors) end
  local warnings = vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.WARN })
  if #warnings > 0 then output = output .. "  " .. tostring(#warnings) end
  return output
end

StatusLine = {}
StatusLine.active = function()
  return table.concat({
    " #%n ",
    mode(),
    " ",
    -- filetype(),
    filepath(),
    fname(),
    git(),
    "%=",
    lsp(),
    lsp_errors(),
    " ",
    lineinfo(),
  })
end
StatusLine.inactive = function() return "#%n %F %m " end

vim.api.nvim_create_augroup("SL", { clear = true })

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
  group = "SL",
  callback = function() vim.opt_local.statusline = "%!v:lua.StatusLine.active()" end,
})
vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
  group = "SL",
  callback = function() vim.opt_local.statusline = "%!v:lua.StatusLine.inactive()" end,
})

-- local align_right = "%="
--
-- local sep = " "
-- local bar = "│"
-- local sep = "  "

-- vim.o.statusline = "%(%m%R%h%) #%n %f "
--   .. bar
--   .. "%#git#%"
--   .. align_right
--   .. lsp_clients()
--   .. sep
--   .. lsp_errors()
--   .. "%l:%c"
