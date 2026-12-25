# Omarchy 用の開発設定

Omarchy の Bash、Ghostty、LazyVim を前提にしています。tmux は自動起動しません。
Git の本人情報、アクセス制限、認証情報、端末固有の設定は各PCで管理します。

1. ghq、tig、tree、fzf、mise を用意し、必要に応じて `mise use --global node@lts` を実行します。
2. リポジトリのルートで `setup-linux.sh` とコピー元の設定を確認し、`./setup-linux.sh` を実行します。
3. 新しい端末で `ghq root` と `node -v` を確認します。Ctrl+] でリポジトリを選択できます。
4. Neovim を開いて追加プラグインのインストールを待ち、必要なら `:Mason` から vtsls を導入します。Jest のテスト実行は手動です。

スクリプトは既存設定をローカルのバックアップ先に保存します。
Bash、Git、Ghostty の設定はリポジトリへのリンクなので、更新が直接反映されます。Neovim の設定はコピーなので、更新したら再実行します。バックアップやホームディレクトリの設定全体を Git に追加しないでください。

## 反映範囲

- バックアップ先は `~/.local/state/dev-backup.*`。`~/.config/dev/` に Bash・Git・Ghostty 設定へのリンクを、Neovim に `dev_*.lua` を置きます。Bash と Git は macOS と共通の `bash/common.bash` と `git/common` を読みます。Bash の端末固有設定は `~/.bashrc.local` に置けます。
- Neovim は共通の LSP・Treesitter・Snacks と Linux 用の Slim・Jest を読み込みます。既存のテーマと LazyVim の extras は維持します。
- `~/.tigrc`、`~/.config/git/ignore`、`~/.config/mise/conf.d/common.toml` は未作成の場合だけ追加します。Git ignore はリポジトリへのリンクなので、更新が直接反映されます。
- mise は Ruby・Node のバージョンファイル読み取り設定だけを取り込みます。ツールのインストールや Node の既定バージョン変更は行いません。
