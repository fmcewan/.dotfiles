local function open_oil()
  require("oil").open()
end

local function open_oil_if_empty()
  if vim.fn.argc() == 0 and vim.api.nvim_buf_get_name(0) == "" then
    vim.schedule(open_oil)
  end
end

return {
  {
    "stevearc/oil.nvim",
    lazy = false,
    opts = {
      default_file_explorer = true,
      view_options = { show_hidden = true },
    },
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
      { "<leader>e", "<cmd>Oil<cr>", desc = "Oil" },
    },
    init = function()
      vim.api.nvim_create_autocmd("VimEnter", { callback = open_oil_if_empty })
    end,
  },
  {
    "folke/snacks.nvim",
    opts = {
      explorer = { enabled = false },
      dashboard = { enabled = false },
    },
  },
}
