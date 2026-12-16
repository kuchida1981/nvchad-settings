require "nvchad.autocmds"

-- Reset nvdash buttons on close so reopening :Nvdash rolls fresh art, fortune, git & recent files
vim.api.nvim_create_autocmd("BufWinLeave", {
  group = vim.api.nvim_create_augroup("CustomNvdashRefresh", { clear = true }),
  callback = function(args)
    if vim.bo[args.buf].filetype == "nvdash" then
      require("configs.nvdash").reset_for_next_open()
    end
  end,
})
