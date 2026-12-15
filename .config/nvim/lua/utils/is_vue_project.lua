---@return boolean
return function()
  local paths = vim.fs.find('@vue', { path = "./node_modules", type = 'directory' })
  return #paths > 0
end
