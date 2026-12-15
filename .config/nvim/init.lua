if vim.g.vscode then
  -- for vscode-neovim only
  require "vscode-neovim"
else

  require "auto-commands"
  require "plugin"
  require "keymaps"
  require "options"
  require "color-scheme"
  require "commands"
  require "lsp"

end

-- debug plugin inactivate
-- require "plugin.nvim-dap"
-- require "plugin.nvim-dap-ui"

