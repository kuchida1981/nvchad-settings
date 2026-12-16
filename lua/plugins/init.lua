---@type NvPluginSpec[]
return {
  -- init.lua bootstraps lazy.nvim with `--branch=stable`, but `stable` is a
  -- tag (there is no refs/heads/stable), so it must be pinned with `tag`, not
  -- `branch`. :Lazy update still follows it because lazy fetches with
  -- `--tags --force`.
  { "folke/lazy.nvim", tag = "stable" },
}
