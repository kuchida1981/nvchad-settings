---@type NvPluginSpec[]
return {
  -- init.lua bootstraps lazy.nvim with `--branch=stable`. Track the same
  -- branch here; otherwise :Lazy update follows main and lazy-lock.json
  -- flips between the stable tag and main's head on every fresh install.
  { "folke/lazy.nvim", branch = "stable" },
}
