-- Run :checkhealth for the given providers and fail on any ERROR entry.
-- Usage: nvim --headless -c "luafile .github/scripts/checkhealth.lua" -c qa
-- Neovim exits 0 even when a health check reports errors, so this script
-- reports through `cquit` itself.
local targets = { "lazy" }
local failures = {}

for _, name in ipairs(targets) do
  vim.cmd("checkhealth " .. name)
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)

  if vim.bo.filetype ~= "checkhealth" or #lines == 0 then
    table.insert(failures, ("checkhealth %s produced no report"):format(name))
  end

  for _, line in ipairs(lines) do
    if line:find("ERROR", 1, true) then
      table.insert(failures, ("[%s] %s"):format(name, vim.trim(line)))
    end
  end
  vim.cmd "bwipeout!"
end

if #failures > 0 then
  io.stderr:write("checkhealth FAILED:\n  - " .. table.concat(failures, "\n  - ") .. "\n")
  vim.cmd "cquit 1"
end

print "checkhealth OK"
