-- Startup smoke test for CI (run inside a fully configured headless Neovim).
-- Neovim exits with 0 even when Lua errors occur, so every check here
-- reports through `cquit` to make the CI job fail explicitly.
local failures = {}

local function fail(msg)
  table.insert(failures, msg)
end

-- 1. Every plugin declared in the spec must be installed.
local ok_lazy, lazy_config = pcall(require, "lazy.core.config")
if not ok_lazy then
  fail("lazy.nvim is not loaded: " .. tostring(lazy_config))
else
  for name, plugin in pairs(lazy_config.plugins) do
    if not plugin._.installed then
      fail("plugin not installed: " .. name)
    end
  end
end

-- 2. User modules must load without errors.
for _, mod in ipairs { "options", "autocmds", "mappings", "chadrc", "configs.nvdash" } do
  local ok, err = pcall(require, mod)
  if not ok then
    fail(("require('%s') failed: %s"):format(mod, err))
  end
end

-- 3. No error message may have been recorded during startup.
if vim.v.errmsg ~= "" then
  fail("v:errmsg: " .. vim.v.errmsg)
end

if #failures > 0 then
  io.stderr:write("Smoke test FAILED:\n  - " .. table.concat(failures, "\n  - ") .. "\n")
  vim.cmd "cquit 1"
end

print "Smoke test OK"
