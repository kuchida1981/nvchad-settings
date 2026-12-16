-- Run :checkhealth for the given providers and fail on any ERROR entry.
-- Usage: nvim --headless -c "luafile .github/scripts/checkhealth.lua" -c qa
-- Neovim exits 0 even when a health check reports errors, so this script
-- reports through `cquit` itself.
local targets = { "lazy" }
local failures = {}

-- Known-benign ERROR lines (plain-text substrings). No plugin here uses
-- luarocks, but lazy.nvim reports an ERROR when luarocks is missing, which
-- is the case on CI runners.
local ignored = {
  "bin/luarocks} not installed",
}

-- A report entry looks like "- ERROR ..." (older Neovim) or "- ❌ ERROR ..."
-- (newer); matching the label avoids false hits like "NO_ERROR_FLAG".
local function is_error(line)
  return line:match "^%s*%-%s+[^%a]*ERROR%f[%A]" ~= nil
end

local function is_ignored(line)
  for _, pattern in ipairs(ignored) do
    if line:find(pattern, 1, true) then
      return true
    end
  end
  return false
end

-- Newer Neovim versions run :checkhealth asynchronously, so the buffer is
-- still empty right after the command returns. Wait until its content stops
-- changing (and is non-trivial) before inspecting it.
local function report_lines()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local settled = #lines > 1 and not lines[1]:find("Running healthchecks", 1, true)
  return lines, settled
end

local function wait_for_report()
  local last, stable = nil, 0
  local settled_in_time = vim.wait(30000, function()
    local lines, settled = report_lines()
    local snapshot = table.concat(lines, "\n")
    if settled and snapshot == last then
      stable = stable + 1
    else
      stable = 0
    end
    last = snapshot
    return stable >= 3
  end, 200)
  return (report_lines()), settled_in_time
end

for _, name in ipairs(targets) do
  vim.cmd("checkhealth " .. name)
  local lines, settled_in_time = wait_for_report()

  if not settled_in_time then
    table.insert(failures, ("checkhealth %s did not finish within 30s"):format(name))
  end

  if vim.bo.filetype ~= "checkhealth" or #lines == 0 then
    table.insert(failures, ("checkhealth %s produced no report"):format(name))
  end

  for _, line in ipairs(lines) do
    if is_error(line) and not is_ignored(line) then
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
