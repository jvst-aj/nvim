local map = vim.keymap.set

-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Disable hiding code block language markers (backsticks) on Markdown files
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown" },
  callback = function()
    vim.opt_local.conceallevel = 0
  end,
})

-- Query actions use Dadbod UI's buffer-local <Plug> mappings.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("DadbodKeymaps", { clear = true }),
  pattern = { "sql", "mysql", "plsql", "javascript" },
  callback = function(event)
    map({ "n", "x" }, "<Leader>de", "<Plug>(DBUI_ExecuteQuery)", {
      buffer = event.buf,
      desc = "Execute database query",
    })
    map("n", "<Leader>ds", "<Plug>(DBUI_SaveQuery)", { buffer = event.buf, desc = "Save database query" })
    map(
      "n",
      "<Leader>dp",
      "<Plug>(DBUI_EditBindParameters)",
      { buffer = event.buf, desc = "Edit query bind parameters" }
    )
  end,
})
