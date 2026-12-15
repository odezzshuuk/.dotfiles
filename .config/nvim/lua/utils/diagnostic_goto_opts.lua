---@param count integer
---@return table
return function(count)
  return {
    count = count,
    float = true,
    border = "rounded",
    severity = {
      min = vim.diagnostic.severity.ERROR,
    }
  }
end
