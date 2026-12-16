local M = {}

local api = vim.api
local fn = vim.fn

-- Seed RNG with high-resolution timer so rapid restarts still vary
math.randomseed(os.time() + math.floor(vim.uv.hrtime() % 1000000))
for _ = 1, 3 do
  math.random()
end

local last_art_idx = nil

local fallback_colors = {
  blue = "#79c0ff",
  cyan = "#56d4dd",
  green = "#56d364",
  light_grey = "#6a6f74",
  nord_blue = "#58a6ff",
  orange = "#ffab70",
  pink = "#ec6cb9",
  purple = "#d2a8ff",
  red = "#ff7f8d",
  sun = "#ffea7f",
  teal = "#39c5cf",
  vibrant_green = "#85e89d",
  white = "#d3dbe3",
  yellow = "#ffdf5d",
}

local function get_palette()
  local ok, palette = pcall(function()
    return require("base46").get_theme_tb "base_30"
  end)
  if ok and type(palette) == "table" then
    return vim.tbl_extend("keep", palette, fallback_colors)
  end
  return fallback_colors
end

function M.setup_highlights()
  local c = get_palette()
  local hls = {
    NvDashArtBlue = { fg = c.blue, bold = true },
    NvDashArtCyan = { fg = c.cyan, bold = true },
    NvDashArtGreen = { fg = c.vibrant_green, bold = true },
    NvDashArtYellow = { fg = c.yellow, bold = true },
    NvDashArtOrange = { fg = c.orange, bold = true },
    NvDashArtPink = { fg = c.pink, bold = true },
    NvDashArtPurple = { fg = c.purple, bold = true },
    NvDashArtRed = { fg = c.red, bold = true },
    NvDashArtWhite = { fg = c.white, bold = true },
    NvDashArtMuted = { fg = c.light_grey },

    NvDashGreeting = { fg = c.cyan, bold = true },
    NvDashDate = { fg = c.light_grey },
    NvDashQuote = { fg = c.white, italic = true },
    NvDashSection = { fg = c.nord_blue, bold = true },
    NvDashDivider = { fg = c.light_grey },
    NvDashGitBranch = { fg = c.purple, bold = true },
    NvDashGitClean = { fg = c.green },
    NvDashGitDirty = { fg = c.orange },
    NvDashDir = { fg = c.blue, bold = true },
    NvDashRecent = { fg = c.white },
    NvDashAction = { fg = c.white },
    NvDashActionSpecial = { fg = c.yellow, bold = true },

    NvDashLuckUltra = { fg = c.pink, bold = true },
    NvDashLuckGreat = { fg = c.yellow, bold = true },
    NvDashLuckGood = { fg = c.green, bold = true },
    NvDashLuckNice = { fg = c.cyan, bold = true },
    NvDashLuckCalm = { fg = c.purple, bold = true },
  }

  for name, val in pairs(hls) do
    api.nvim_set_hl(0, name, val)
  end
end

local C = {
  blue = "NvDashArtBlue",
  cyan = "NvDashArtCyan",
  green = "NvDashArtGreen",
  yellow = "NvDashArtYellow",
  orange = "NvDashArtOrange",
  pink = "NvDashArtPink",
  purple = "NvDashArtPurple",
  red = "NvDashArtRed",
  white = "NvDashArtWhite",
  muted = "NvDashArtMuted",
}

-- Each art uses only fixed-width ASCII / Box Drawing / Block Elements
-- so alignment stays rock-solid across all terminal fonts.
-- stylua: ignore start
local arts = {
  {
    name = "Neovim Neon",
    lines = {
      { { "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗  ", C.cyan } },
      { { "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║  ", C.blue } },
      { { "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║  ", C.purple } },
      { { "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║  ", C.pink } },
      { { "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║  ", C.orange } },
      { { "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝  ", C.yellow } },
    },
  },
  {
    name = "Space Rocket",
    lines = {
      { { "       *       ", C.yellow }, { "    /\\    ", C.white }, { "        .      *  ", C.cyan } },
      { { "   .           ", C.cyan }, { "   /  \\   ", C.white }, { "   *              ", C.yellow } },
      {
        { "               ", C.muted },
        { "  | ", C.white },
        { "NV", C.cyan },
        { " |  ", C.white },
        { "        .         ", C.purple },
      },
      {
        { "      *        ", C.purple },
        { "  | ", C.white },
        { "()", C.yellow },
        { " |  ", C.white },
        { "                  ", C.muted },
      },
      { { "               ", C.muted }, { " /|____|\\ ", C.blue }, { "    *       .     ", C.yellow } },
      { { "    .     *    ", C.cyan }, { "   /\\/\\   ", C.orange }, { "                  ", C.muted } },
      { { "               ", C.muted }, { "   \\  /   ", C.red }, { "   ~ Launch ~     ", C.pink } },
    },
  },
  {
    name = "Neko Coder",
    lines = {
      { { "             /\\_____/\\             ", C.orange } },
      { { "            /  ", C.orange }, { "o   o", C.yellow }, { "  \\            ", C.orange } },
      { { "           ( ==  ", C.orange }, { "^", C.pink }, { "  == )           ", C.orange } },
      { { "            )         (            ", C.orange } },
      { { "           (           )           ", C.orange } },
      { { "          ( (  )   (  ) )          ", C.orange } },
      {
        { "       [  ", C.muted },
        { "nvim --nyaa", C.cyan },
        { "  ]  ", C.muted },
        { "~~~      ", C.orange },
      },
    },
  },
  {
    name = "Night Owl",
    lines = {
      { { "     .     ", C.yellow }, { " ,_     _, ", C.purple }, { "     *     ", C.yellow } },
      { { "           ", C.muted }, { " | \\___/ | ", C.purple }, { "           ", C.muted } },
      {
        { "   *       ", C.cyan },
        { " |= ", C.purple },
        { "O", C.yellow },
        { ".", C.orange },
        { "O", C.yellow },
        { " =| ", C.purple },
        { "     .     ", C.cyan },
      },
      {
        { "           ", C.muted },
        { " \\  ", C.purple },
        { "\\^/", C.orange },
        { "  / ", C.purple },
        { "           ", C.muted },
      },
      { { "           ", C.muted }, { "  )=====(  ", C.blue }, { "           ", C.muted } },
      { { "    ~~~~~~~", C.green }, { "===m===m===", C.orange }, { "~~~~~~~    ", C.green } },
    },
  },
  {
    name = "RPG Slime",
    lines = {
      { { "                ", C.muted }, { "▄▄", C.cyan }, { "                ", C.muted } },
      { { "              ", C.muted }, { "▄████▄", C.cyan }, { "              ", C.muted } },
      {
        { "            ", C.muted },
        { "▄██", C.cyan },
        { "█", C.white },
        { "█████▄", C.cyan },
        { "            ", C.muted },
      },
      {
        { "           ", C.muted },
        { "███", C.blue },
        { "▀", C.white },
        { "███", C.blue },
        { "▀", C.white },
        { "████", C.blue },
        { "           ", C.muted },
      },
      {
        { "           ", C.muted },
        { "████", C.blue },
        { "▄██▄", C.pink },
        { "████", C.blue },
        { "           ", C.muted },
      },
      { { "            ", C.muted }, { "▀████████▀", C.blue }, { "            ", C.muted } },
      { { "    > ", C.yellow }, { "A wild SLIME appeared!", C.white }, { "      ", C.muted } },
    },
  },
  {
    name = "Retro Terminal",
    lines = {
      { { "       ╭──────────────────────────╮       ", C.blue } },
      {
        { "       │ ", C.blue },
        { "$ ", C.yellow },
        { "nvim                   ", C.green },
        { "│       ", C.blue },
      },
      { { "       │ ", C.blue }, { "> Ready to build magic_  ", C.green }, { "│       ", C.blue } },
      { { "       │ ", C.blue }, { "  [ NORMAL ]  UTF-8      ", C.cyan }, { "│       ", C.blue } },
      { { "       ╰───────────┬──┬───────────╯       ", C.blue } },
      { { "                 ╭─┴──┴─╮                 ", C.muted } },
      { { "          ╭──────┴──────┴──────╮          ", C.muted } },
    },
  },
  {
    name = "Coffee Break",
    lines = {
      { { "               ", C.muted }, { "(  )   (   )  )", C.white }, { "          ", C.muted } },
      { { "                ", C.muted }, { ") (   )  (  (", C.muted }, { "           ", C.muted } },
      { { "              ", C.muted }, { "╭──────────────╮", C.orange }, { "          ", C.muted } },
      {
        { "              ", C.muted },
        { "│ ", C.orange },
        { "COFFEE & VIM", C.yellow },
        { " ├──╮", C.orange },
        { "       ", C.muted },
      },
      { { "              ", C.muted }, { "│              │  │", C.orange }, { "       ", C.muted } },
      { { "              ", C.muted }, { "╰──────────────┴──╯", C.orange }, { "       ", C.muted } },
      { { "            ", C.muted }, { "════════════════════", C.yellow }, { "        ", C.muted } },
    },
  },
  {
    name = "Campfire",
    lines = {
      { { "       *       ", C.yellow }, { "   /\\   ", C.yellow }, { "       .       ", C.cyan } },
      { { "               ", C.muted }, { "  /  \\  ", C.orange }, { "   *           ", C.yellow } },
      { { "     .         ", C.cyan }, { " ( /\\ ) ", C.orange }, { "               ", C.muted } },
      { { "               ", C.muted }, { "( (  ) )", C.red }, { "      .        ", C.purple } },
      { { "              ", C.muted }, { "══/\\══/\\══", C.orange }, { "              ", C.muted } },
      { { "            ", C.muted }, { "▄████████████▄", C.muted }, { "            ", C.muted } },
      { { "        ~ ", C.orange }, { "BONFIRE LIT", C.yellow }, { " ~ Rest here     ", C.muted } },
    },
  },
}
-- stylua: ignore end

local fortunes = {
  {
    weight = 5,
    rank = "超大吉 ★",
    hl = "NvDashLuckUltra",
    tip = "伝説のノーバグDAY！何でも書ける気がする",
  },
  {
    weight = 20,
    rank = "大吉",
    hl = "NvDashLuckGreat",
    tip = "一発ビルド＆テスト全緑の予感！",
  },
  {
    weight = 20,
    rank = "大吉",
    hl = "NvDashLuckGreat",
    tip = "難問がふっと閃く最高のコンディション",
  },
  {
    weight = 20,
    rank = "中吉",
    hl = "NvDashLuckGood",
    tip = "リファクタリングが気持ちよく捗りそう",
  },
  {
    weight = 15,
    rank = "小吉",
    hl = "NvDashLuckNice",
    tip = "まずは小さなコミットから軽やかに始めよう",
  },
  {
    weight = 12,
    rank = "吉",
    hl = "NvDashLuckNice",
    tip = "エラーメッセージをよく読むと思わぬ近道が",
  },
  {
    weight = 8,
    rank = "末吉",
    hl = "NvDashLuckCalm",
    tip = "こまめな :w と水分補給が今日のラッキーアクション",
  },
}

local quotes = {
  "Make it work, make it right, make it fast.",
  "Code is like humor. When you have to explain it, it's bad.",
  "First, solve the problem. Then, write the code.",
  "Simplicity is the soul of efficiency.",
  "Talk is cheap. Show me the code.",
  "Programs must be written for people to read.",
  "Premature optimization is the root of all evil.",
  "今日の小さな一歩が、明日の大きなリリースになる。",
  "完璧を目指すより、まず動かしてみよう。",
  "いいコードは、未来の自分へのプレゼント。",
  "迷ったらまずテストを書こう。",
  "深呼吸して、目の前の1行に集中しよう。",
  "Tip: Press 'r' here anytime to roll a new vibe!",
  "Tip: Use <Space>fr for Frecency & <Space>fg for Grep.",
  "Tip: Don't forget to stretch and hydrate!",
}

local function pick_art()
  local idx = math.random(1, #arts)
  if #arts > 1 and idx == last_art_idx then
    idx = (idx % #arts) + 1
  end
  last_art_idx = idx
  return arts[idx]
end

local function pick_fortune()
  local total = 0
  for _, item in ipairs(fortunes) do
    total = total + item.weight
  end
  local roll = math.random(1, total)
  local acc = 0
  for _, item in ipairs(fortunes) do
    acc = acc + item.weight
    if roll <= acc then
      return item
    end
  end
  return fortunes[2]
end

local function get_greeting()
  local hour = tonumber(os.date "%H") or 12
  if hour >= 5 and hour < 11 then
    return "󰖜  Good Morning!"
  elseif hour >= 11 and hour < 17 then
    return "󰖙  Good Afternoon!"
  elseif hour >= 17 and hour < 22 then
    return "󰖔  Good Evening!"
  else
    return "󰽥  Happy Late Night Coding!"
  end
end

local function run_git(args, cwd, timeout_ms)
  local cmd = vim.list_extend({ "git" }, args)
  local ok, obj = pcall(vim.system, cmd, { text = true, cwd = cwd })
  if not ok then
    return nil
  end
  local res = obj:wait(timeout_ms)
  if not res or res.code ~= 0 then
    return nil
  end
  return res.stdout or ""
end

local function get_git_info()
  if fn.executable "git" ~= 1 then
    return nil
  end

  local cwd = fn.getcwd()
  local git_dir = vim.fs.find(".git", { path = cwd, upward = true })[1]
  if not git_dir then
    return nil
  end

  local branch_out = run_git({ "rev-parse", "--abbrev-ref", "HEAD" }, cwd, 300)
  if not branch_out then
    return nil
  end
  local branch = vim.trim(branch_out)
  if branch == "" then
    return nil
  end

  local status_out = run_git({ "status", "--porcelain" }, cwd, 500)
  local dirty = nil
  if status_out then
    dirty = 0
    for _ in status_out:gmatch "[^\r\n]+" do
      dirty = dirty + 1
    end
  end

  return { branch = branch, dirty = dirty }
end

local function shorten_path(filepath, max_len)
  local cwd = fn.getcwd()
  local display
  if vim.startswith(filepath, cwd .. "/") then
    display = filepath:sub(#cwd + 2)
  else
    display = fn.fnamemodify(filepath, ":~")
  end

  if api.nvim_strwidth(display) <= max_len then
    return display
  end

  local tail = fn.fnamemodify(display, ":t")
  local parent = fn.fnamemodify(display, ":h:t")
  local compact = "…/" .. parent .. "/" .. tail
  if api.nvim_strwidth(compact) <= max_len then
    return compact
  end

  return "…/" .. tail
end

local function get_recent_files(limit)
  local results = {}
  local seen = {}

  for _, filepath in ipairs(vim.v.oldfiles or {}) do
    if #results >= limit then
      break
    end
    local is_valid = filepath ~= ""
      and not seen[filepath]
      and not filepath:match "COMMIT_EDITMSG$"
      and not filepath:match "^/tmp/"
      and not filepath:match "^/private/var/"
      and not filepath:match "NvimTree_"
    if is_valid then
      local stat = vim.uv.fs_stat(filepath)
      if stat and stat.type == "file" then
        seen[filepath] = true
        table.insert(results, {
          path = filepath,
          label = shorten_path(filepath, 42),
        })
      end
    end
  end

  return results
end

local function get_footer_text()
  local ok, lazy = pcall(require, "lazy")
  local ver = vim.version()
  local ver_str = string.format("v%d.%d.%d", ver.major, ver.minor, ver.patch)
  if ok then
    local stats = lazy.stats()
    local ms = math.floor(stats.startuptime)
    return string.format("  %d/%d plugins in %d ms  │   %s", stats.loaded, stats.count, ms, ver_str)
  end
  return " Neovim " .. ver_str
end

function M.build()
  M.setup_highlights()

  local art = pick_art()
  local fortune = pick_fortune()
  local quote = quotes[math.random(1, #quotes)]
  local date_str = os.date "%Y-%m-%d (%a)"
  local git = get_git_info()
  local cwd_name = fn.fnamemodify(fn.getcwd(), ":t")
  local recent = get_recent_files(5)

  local buttons = {}

  -- 1. Random colorful ASCII art
  for _, line in ipairs(art.lines) do
    local row = { multicolumn = true, group = "art", no_gap = true }
    for _, seg in ipairs(line) do
      table.insert(row, { txt = seg[1], hl = seg[2] })
    end
    table.insert(buttons, row)
  end

  table.insert(buttons, { txt = "", no_gap = true, content = "fit" })

  -- 2. Greeting + Date
  table.insert(buttons, {
    multicolumn = true,
    content = "fit",
    no_gap = true,
    { txt = get_greeting(), hl = "NvDashGreeting" },
    { txt = "   ", hl = "NvDashDate" },
    { txt = date_str, hl = "NvDashDate" },
  })

  -- 3. Coding Omikuji
  table.insert(buttons, {
    multicolumn = true,
    content = "fit",
    no_gap = true,
    { txt = "✦ 今日の運勢: ", hl = "NvDashDate" },
    { txt = "[" .. fortune.rank .. "] ", hl = fortune.hl },
    { txt = fortune.tip, hl = "NvDashQuote" },
  })

  -- 4. Random Quote
  table.insert(buttons, {
    txt = "“" .. quote .. "”",
    hl = "NvDashDate",
    no_gap = true,
    content = "fit",
  })

  -- 5. Workspace & Git status
  table.insert(buttons, { txt = "─", hl = "NvDashDivider", no_gap = true, rep = true })

  local ws_row = {
    multicolumn = true,
    content = "fit",
    no_gap = true,
    { txt = "󰉋 " .. cwd_name, hl = "NvDashDir" },
  }
  if git then
    table.insert(ws_row, { txt = "   󰘬 " .. git.branch, hl = "NvDashGitBranch" })
    if git.dirty ~= nil then
      if git.dirty > 0 then
        table.insert(ws_row, { txt = string.format("  ● %d changed", git.dirty), hl = "NvDashGitDirty" })
      else
        table.insert(ws_row, { txt = "  ✓ clean", hl = "NvDashGitClean" })
      end
    end
  end
  table.insert(buttons, ws_row)

  table.insert(buttons, { txt = "─", hl = "NvDashDivider", no_gap = true, rep = true })

  -- 6. Quick Action Buttons
  local actions = {
    { txt = "  Find File", keys = "ff", cmd = "Telescope find_files", hl = "NvDashAction", no_gap = true },
    { txt = "󰋚  Frecency Files", keys = "fr", cmd = "Telescope frecency", hl = "NvDashAction", no_gap = true },
    { txt = "󰈭  Live Grep", keys = "fg", cmd = "Telescope live_grep_args", hl = "NvDashAction", no_gap = true },
    { txt = "  Calendar", keys = "cl", cmd = "Calendar", hl = "NvDashAction", no_gap = true },
    {
      txt = "󱥚  Themes",
      keys = "th",
      cmd = "lua require('nvchad.themes').open()",
      hl = "NvDashAction",
      no_gap = true,
    },
    {
      txt = "  Shuffle Art & Fortune",
      keys = "r",
      cmd = "lua require('configs.nvdash').refresh()",
      hl = "NvDashActionSpecial",
      no_gap = true,
    },
    { txt = "󰗼  Quit", keys = "q", cmd = "qa", hl = "NvDashDivider", no_gap = true },
  }
  for _, act in ipairs(actions) do
    table.insert(buttons, act)
  end

  -- 7. Recent Files (quick open with 1-5)
  if #recent > 0 then
    table.insert(buttons, { txt = "", no_gap = true, content = "fit" })
    table.insert(buttons, { txt = "  Recent Files", hl = "NvDashSection", no_gap = true })
    for idx, file in ipairs(recent) do
      table.insert(buttons, {
        txt = "  󰈙 " .. file.label,
        keys = tostring(idx),
        cmd = "edit " .. fn.fnameescape(file.path),
        hl = "NvDashRecent",
        no_gap = true,
      })
    end
  end

  -- 8. Footer
  table.insert(buttons, { txt = "─", hl = "NvDashDivider", no_gap = true, rep = true })
  table.insert(buttons, {
    txt = get_footer_text,
    hl = "NvDashFooter",
    no_gap = true,
    content = "fit",
  })

  return buttons
end

function M.refresh()
  local nvconfig = require "nvconfig"
  nvconfig.nvdash.buttons = M.build()

  local buf = vim.g.nvdash_buf
  local win = vim.g.nvdash_win
  if buf and api.nvim_buf_is_valid(buf) and win and api.nvim_win_is_valid(win) then
    -- Temporarily mark buflisted so nvdash.open keeps the current window
    vim.bo[buf].buflisted = true
    vim.bo[buf].modifiable = true
    require("nvchad.nvdash").open(buf, win, "open")
  else
    require("nvchad.nvdash").open()
  end
end

function M.reset_for_next_open()
  local nvconfig = require "nvconfig"
  nvconfig.nvdash.buttons = M.build
end

return M
