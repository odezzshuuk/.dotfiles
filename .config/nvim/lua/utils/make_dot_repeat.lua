---Create a dot-repeat wrapper for the given function.
---@param func fun():nil function to repeat
---@param func_name string function name e.g. "v:lua.GlobalGroup.func_name"
---@return fun(motion: string|nil):nil
return function(func, func_name)
  return function(motion)
    if motion == nil then
      -- if the function is called from keymap or command
      func()
      vim.o.operatorfunc = func_name
      vim.api.nvim_feedkeys("g@l", "n", true)
    else
      func()
    end
  end
end
