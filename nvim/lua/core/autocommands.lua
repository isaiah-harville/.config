vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  desc = "Strip trailing whitespace",
  command = ":%s/\\s\\+$//e"
})

