-- Vault location. Override with $OBSIDIAN_VAULT if the vault lives elsewhere.
local vault = os.getenv "OBSIDIAN_VAULT" or (os.getenv "HOME" .. "/Obsidian")

---@type NvPluginSpec[]
return {
  {
    "obsidian-nvim/obsidian.nvim",
    version = "*",
    -- Load only for markdown files inside the vault (or when :Obsidian is run),
    -- so ordinary markdown editing elsewhere is unaffected.
    cmd = "Obsidian",
    event = {
      "BufReadPre " .. vault .. "/*.md",
      "BufNewFile " .. vault .. "/*.md",
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    ---@module "obsidian"
    ---@type obsidian.config
    opts = {
      legacy_commands = false,
      workspaces = {
        { name = "main", path = vault },
      },
      -- nvim-cmp is what NvChad ships; picker follows telescope.
      completion = { nvim_cmp = true, min_chars = 2 },
      picker = { name = "telescope.nvim" },
    },
  },
}
