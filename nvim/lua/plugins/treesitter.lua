return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      -- markdown の箇条書きで改行したときに勝手にインデントされるのを止める
      indent = { disable = { "markdown" } },
    },
  },
}
