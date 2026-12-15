---@param win_id integer
---@return boolean
return function(win_id)
  local config = vim.api.nvim_win_get_config(win_id)
  return not config.relative or config.relative == ""
end
