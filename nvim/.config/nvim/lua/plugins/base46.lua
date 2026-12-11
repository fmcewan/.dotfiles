local has_dms = vim.uv.fs_stat(vim.fn.expand("~/.config/DankMaterialShell")) ~= nil

return {
  {
    "AvengeMedia/base46",
    enabled = has_dms,
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("dms")
    end,
  },
}
