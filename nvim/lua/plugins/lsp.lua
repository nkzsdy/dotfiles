return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- 設定の無いプロジェクトで起動すると落ちるので止める
        sorbet = { enabled = false },
        -- DB に接続しないと使えず、SQL を開くたびに警告が出るので止める
        sqls = { enabled = false },
        -- 保存したときに YAML を整形しない
        yamlls = { settings = { yaml = { format = { enable = false } } } },
      },
    },
  },
}
