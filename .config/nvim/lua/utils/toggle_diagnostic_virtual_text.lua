return function()
  vim.g.diagnostic_hide_flag = not vim.g.diagnostic_hide_flag

  if vim.g.diagnostic_hide_flag then
    vim.diagnostic.hide()
  else
    vim.diagnostic.show()
  end
end
