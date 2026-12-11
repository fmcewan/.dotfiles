return {
  {
    "lervag/vimtex",
    init = function()
      vim.g.vimtex_view_method = "zathura_simple"
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_compiler_latexmk = {
        continuous = 1,
      }
    end,
  },
}
