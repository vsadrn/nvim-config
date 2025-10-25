vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function() vim.hl.on_yank({ timeout = 150 }) end,
})

local function blade_include(fname)
  if not fname or fname == "" then return fname end
  local view_path = "resources/views/" .. fname:gsub("%.", "/") .. ".blade.php"
  return vim.fn.fnamemodify(view_path, ":p")
end

vim.g.blade_include = blade_include

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "blade", "php" },
  callback = function()
    vim.opt_local.iskeyword:append(".")
    vim.opt_local.includeexpr = "blade_include(v:fname)"
    vim.opt_local.path:prepend("resources/views/**")
  end,
})

-- Resolve imports in SvelteKit and related TypeScript/JS files
local function svelte_include(fname)
  if not fname or fname == "" then return fname end

  -- Remove surrounding quotes if any
  fname = fname:gsub([["]], ""):gsub([['']], "")

  -- Normalize relative and alias paths
  fname = fname
    :gsub("^%./", "")
    :gsub("^%.%./", "")
    :gsub("^%$lib/", "lib/")
    :gsub("^%$routes/", "routes/")
    :gsub("^%$components/", "lib/components/")

  -- -- Replace dots inside import path (rare but possible)
  -- fname = fname:gsub("%.", "/")

  -- Extensions to try
  local exts = { ".svelte", ".ts", ".js" }

  -- Direct hit
  if vim.fn.filereadable(fname) == 1 then return vim.fn.fnamemodify(fname, ":p") end

  -- Try appending extensions
  for _, ext in ipairs(exts) do
    local try = fname .. ext
    if vim.fn.filereadable(try) == 1 then return vim.fn.fnamemodify(try, ":p") end
  end

  -- Try under src/
  for _, ext in ipairs(exts) do
    local try = "src/" .. fname .. ext
    if vim.fn.filereadable(try) == 1 then return vim.fn.fnamemodify(try, ":p") end
  end

  -- Fallback: return unchanged
  return fname
end

vim.g.svelte_include = svelte_include

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "svelte", "typescript", "javascript" },
  callback = function()
    vim.opt_local.iskeyword:append(".")
    vim.opt_local.includeexpr = "svelte_include(v:fname)"
    vim.opt_local.path:prepend("src/**")
  end,
})

local problematic_chars = {
  { char = "\u{00A0}", desc = "Non-breaking space" },
  { char = "\u{00AD}", desc = "Soft hyphen" },
  { char = "\u{200B}", desc = "Zero-width space" },
  { char = "\u{200C}", desc = "Zero-width non-joiner" },
  { char = "\u{200D}", desc = "Zero-width joiner" },
  { char = "\u{200E}", desc = "Left-to-right mark" },
  { char = "\u{200F}", desc = "Right-to-left mark" },
  { char = "\u{2013}", desc = "En dash" },
  { char = "\u{2014}", desc = "Em dash" },
  { char = "\u{2018}", desc = "Left single quotation mark" },
  { char = "\u{2019}", desc = "Right single quotation mark" },
  { char = "\u{201C}", desc = "Left double quotation mark" },
  { char = "\u{201D}", desc = "Right double quotation mark" },
  { char = "\u{2060}", desc = "Word joiner" },
  { char = "\u{FEFF}", desc = "Zero-width no-break space (BOM)" },
}

local chars = {}
for char, _ in pairs(problematic_chars) do
  table.insert(chars, char)
end

vim.api.nvim_create_autocmd({ "Bufenter", "BufWritePost", "TextChanged", "InsertLeave" }, {
  group = vim.api.nvim_create_augroup("HighlightProblematicUnicode", { clear = true }),
  pattern = "*",
  callback = function()
    vim.fn.clearmatches()
    for _, item in ipairs(problematic_chars) do
      vim.fn.matchadd("Error", item.char)
    end
  end,
})
