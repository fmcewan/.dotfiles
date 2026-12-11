return {
  "Wansmer/treesj",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  keys = { { "<leader>cj", "<cmd>TSJToggle<cr>", desc = "Split/join" } },
  opts = { use_default_keymaps = false },
}
