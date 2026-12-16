return {
  defaults = { lazy = true },
  install = { colorscheme = { "nvchad" } },

  ui = {
    icons = {
      ft = "",
      lazy = "󰂠 ",
      loaded = "",
      not_loaded = "",
    },
  },

  performance = {
    rtp = {
      -- lazy resets 'runtimepath', which drops the lib dir where the distro /
      -- Homebrew ships the bundled treesitter parsers (lua, vim, vimdoc, ...).
      -- Linux: /usr/lib/nvim, macOS: /opt/homebrew/lib/nvim (ARM) or
      -- /usr/local/lib/nvim (Intel). Only existing dirs are added.
      paths = vim.tbl_filter(function(p)
        return vim.uv.fs_stat(p .. "/parser") ~= nil
      end, { "/usr/lib/nvim", "/opt/homebrew/lib/nvim", "/usr/local/lib/nvim" }),
      disabled_plugins = {
        "2html_plugin",
        "tohtml",
        "getscript",
        "getscriptPlugin",
        "gzip",
        "logipat",
        "netrw",
        "netrwPlugin",
        "netrwSettings",
        "netrwFileHandlers",
        "matchit",
        "tar",
        "tarPlugin",
        "rrhelper",
        "spellfile_plugin",
        "vimball",
        "vimballPlugin",
        "zip",
        "zipPlugin",
        "tutor",
        "rplugin",
        "syntax",
        "synmenu",
        "optwin",
        "compiler",
        "bugreport",
        "ftplugin",
      },
    },
  },
}
