# dotfiles

macOS と Omarchy で使う設定。

`~/dotfiles` に置く。

```
git clone https://github.com/nkzsdy/dotfiles.git ~/dotfiles
```

## Omarchy

`~/dotfiles/setup-linux.sh` を実行する。詳しくは [linux/README.md](linux/README.md) を参照。

## macOS

`~/dotfiles/setup.sh` を実行する。

`setup.sh` は、ホームに symlink を張り、ツールを入れる。すでにある設定ファイルは上書きしない。「スキップ」と出たファイルは、中身を確かめて退避してから、もう一度実行する。

最後に、ログインシェルを Homebrew の bash に変える。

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
