-- Install every package listed in the mason.nvim spec's `ensure_installed`
-- and fail if any of them cannot be resolved or installed.
--
-- Nothing in this config consumes `ensure_installed` at startup (NvChad v2.5
-- has no MasonInstallAll), so the list is only verified here.
--
-- Usage: nvim --headless -c "luafile .github/scripts/mason_install.lua" -c qa
local TIMEOUT_MS = 20 * 60 * 1000

local function die(msg)
  io.stderr:write(msg .. "\n")
  vim.cmd "cquit 1"
end

require("lazy").load { plugins = { "mason.nvim" } }
local registry = require "mason-registry"

local spec = require("lazy.core.config").plugins["mason.nvim"]
local opts = require("lazy.core.plugin").values(spec, "opts", false)
local names = opts and opts.ensure_installed or {}
if #names == 0 then
  die "No ensure_installed entries found for mason.nvim"
end

-- Download the registry (a fresh runner has none).
local updated, update_ok = false, false
registry.update(function(success)
  update_ok, updated = success, true
end)
if not vim.wait(TIMEOUT_MS, function() return updated end, 200) or not update_ok then
  die "Failed to update the Mason registry"
end

local failures, pending = {}, 0

for _, name in ipairs(names) do
  local ok, pkg = pcall(registry.get_package, name)
  if not ok then
    table.insert(failures, ("%s: not found in the Mason registry"):format(name))
  elseif pkg:is_installed() then
    print(("already installed: %s"):format(name))
  else
    pending = pending + 1
    print(("installing: %s"):format(name))
    pkg:install({}, function(success, err)
      pending = pending - 1
      if success then
        print(("installed: %s"):format(name))
      else
        table.insert(failures, ("%s: install failed: %s"):format(name, tostring(err)))
      end
    end)
  end
end

if not vim.wait(TIMEOUT_MS, function() return pending == 0 end, 500) then
  die(("Timed out waiting for %d package(s) to install"):format(pending))
end

if #failures > 0 then
  die("Mason install FAILED:\n  - " .. table.concat(failures, "\n  - "))
end

print(("Mason install OK (%d packages)"):format(#names))
