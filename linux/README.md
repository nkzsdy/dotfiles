# Omarchy 用の開発設定

Omarchy の Bash、Ghostty、LazyVim を前提にしています。tmux は自動起動しません。
Git の本人情報、アクセス制限、認証情報、端末固有の設定は各PCで管理します。

1. ghq、tig、tree、fzf、mise を用意し、必要に応じて `mise use --global node@lts` を実行します。
2. リポジトリのルートで `setup-linux.sh` とコピー元の設定を確認し、`./setup-linux.sh` を実行します。
3. 新しい端末で `ghq root` と `node -v` を確認します。Ctrl+] でリポジトリを選択できます。
4. Neovim を開いて追加プラグインのインストールを待ち、必要なら `:Mason` から vtsls を導入します。Jest のテスト実行は手動です。

スクリプトは既存設定をローカルのバックアップ先に保存し、設定ファイルをコピーします。
リポジトリの更新は再実行するまで反映されません。バックアップやホームディレクトリの設定全体を Git に追加しないでください。
