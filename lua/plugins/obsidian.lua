-- Vault location. Override with $OBSIDIAN_VAULT if the vault lives elsewhere.
local vault = os.getenv "OBSIDIAN_VAULT" or (os.getenv "HOME" .. "/Documents/Obsidian/Vault")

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
    init = function()
      -- obsidian.nvim's UI (checkboxes, links, callouts) needs conceallevel 1/2.
      -- The plugin checks it on the first BufEnter after loading, so set it on
      -- BufEnter too (BufWinEnter alone fires too late).
      vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter", "FileType" }, {
        pattern = vault .. "/*.md",
        callback = function()
          vim.opt_local.conceallevel = 2
        end,
      })
    end,
    ---@module "obsidian"
    ---@type obsidian.config
    opts = {
      legacy_commands = false,
      workspaces = {
        { name = "main", path = vault },
      },
      -- Completion is provided by the built-in obsidian-ls LSP server
      -- (completion.nvim_cmp is deprecated).
      -- Default min_chars is 2, which yields no candidates for a bare `[[`.
      completion = { min_chars = 0 },
      picker = { name = "telescope.nvim" },
      -- Mirror the vault's own Obsidian settings (.obsidian/templates.json and
      -- .obsidian/daily-notes.json); the plugin does not read them.
      templates = { folder = "templates" },
      daily_notes = {
        folder = "daily",
        date_format = "YYYY/MM/YYYY-MM-DD",
        template = "daily.md",
        workdays_only = false,
      },
    },
  },
}
