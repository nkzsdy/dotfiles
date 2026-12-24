# dotfiles

macOS と Linux で使う設定。

## 使い方

```
git clone https://github.com/nkzsdy/dotfiles.git ~/dotfiles
~/dotfiles/setup.sh
```

`setup.sh` は、ホームに symlink を張り、ツールを入れる。すでにある設定ファイルは上書きしない。「スキップ」と出たファイルは、中身を確かめて退避してから、もう一度実行する。

Linux では、先に mise、tig、C コンパイラ（Neovim が使う）をパッケージマネージャーで入れておく。

macOS では、最後にログインシェルを Homebrew の bash に変える。

```
echo /opt/homebrew/bin/bash | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/bash
```

## ツールの管理

- 言語と CLI ツール: `mise/common.toml`
- macOS のアプリなど: `.Brewfile`

## 端末ごとの設定

次のファイルは、このリポジトリに入れない。

| ファイル | 書くもの |
|---|---|
| `~/.bashrc.local` | その端末だけの PATH や環境変数 |
| `~/.gitconfig` | その端末だけの Git の設定（別のメールアドレスなど） |
| `~/.config/mise/config.toml` | その端末だけで使うツール |
