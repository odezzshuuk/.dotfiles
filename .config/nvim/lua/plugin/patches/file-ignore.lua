-- Shared ignore rules for file pickers.
--
-- `telescope_ignore_patterns` is the single source of truth, written in
-- Telescope's `file_ignore_patterns` format (Lua patterns). fzf-lua's
-- `files_fd_exclude` (`fd --exclude` arguments) is derived from it so both
-- pickers hide the exact same files.

local M = {}

---@type string[]
M.telescope_ignore_patterns = {
  "%.git/",
  "node_modules/",
  "cache/",
  ".*%.cache",
  "%.venv/",
  ".*%.o",
  ".*%.a",
  ".*%.out",
  ".*%.class",
  ".*%.pdf",
  ".*%.mkv",
  ".*%.mp4",
  ".*%.jpg",
  ".*%.png",
  ".*%.psd",
  ".*%.zip",
  ".*%.glb",
  ".*%.gltf",
  "%.next/",
  "__pycache__/",
  ".*%.blend",
  ".*%.blend1",

  -- unity
  "Temp/",
  "Library/",
  ".*%.meta",
  ".*%.unity",
  ".*%.prefab",
  ".*%.asset",
  ".*%.fbx",
  ".*%.controller",

  -- godot
  ".*%.import",
  ".*%.uid",
}

local GLOB_STAR = "\1"

---Convert a Lua pattern (Telescope format) back to a glob (`fd --exclude`).
---@param pattern string
---@return string, integer
local function lua_pattern_to_glob(pattern)
  -- translate the wildcard, then unescape the Lua magic characters
  local glob = pattern:gsub("%.%*", GLOB_STAR)
  glob = glob:gsub("%%(.)", "%1")
  return glob:gsub(GLOB_STAR, "*")
end

local function construct_fd_exclude()
  local excludes, seen = {}, {}
  for _, pattern in ipairs(M.telescope_ignore_patterns) do
    local glob = lua_pattern_to_glob(pattern)
    if not seen[glob] then
      seen[glob] = true
      excludes[#excludes + 1] = ("--exclude '%s'"):format(glob)
    end
  end
  return table.concat(excludes, " ")
end


---`fd --exclude` arguments matching `telescope_ignore_patterns`.
---@type string
M.files_fd_exclude = construct_fd_exclude()

return M
