-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "github_dark",

  hl_add = {
    NvDashArtBlue = { fg = "blue", bold = true },
    NvDashArtCyan = { fg = "cyan", bold = true },
    NvDashArtGreen = { fg = "vibrant_green", bold = true },
    NvDashArtYellow = { fg = "yellow", bold = true },
    NvDashArtOrange = { fg = "orange", bold = true },
    NvDashArtPink = { fg = "pink", bold = true },
    NvDashArtPurple = { fg = "purple", bold = true },
    NvDashArtRed = { fg = "red", bold = true },
    NvDashArtWhite = { fg = "white", bold = true },
    NvDashArtMuted = { fg = "light_grey" },

    NvDashGreeting = { fg = "cyan", bold = true },
    NvDashDate = { fg = "light_grey" },
    NvDashQuote = { fg = "white", italic = true },
    NvDashSection = { fg = "nord_blue", bold = true },
    NvDashDivider = { fg = "light_grey" },
    NvDashGitBranch = { fg = "purple", bold = true },
    NvDashGitClean = { fg = "green" },
    NvDashGitDirty = { fg = "orange" },
    NvDashDir = { fg = "blue", bold = true },
    NvDashRecent = { fg = "white" },
    NvDashAction = { fg = "white" },
    NvDashActionSpecial = { fg = "yellow", bold = true },

    NvDashLuckUltra = { fg = "pink", bold = true },
    NvDashLuckGreat = { fg = "yellow", bold = true },
    NvDashLuckGood = { fg = "green", bold = true },
    NvDashLuckNice = { fg = "cyan", bold = true },
    NvDashLuckCalm = { fg = "purple", bold = true },
  },
}

M.nvdash = {
  load_on_startup = true,
  header = {},
  buttons = function()
    return require("configs.nvdash").build()
  end,
}

return M
