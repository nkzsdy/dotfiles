#!/usr/bin/env bash
# この dotfiles を端末に反映する。何度実行してもよい
set -euo pipefail
cd "$(dirname "$0")"
repo=$PWD

# リポジトリのファイルから、ホームのパスへ symlink を張る。すでに別のものがあれば何もしない
link() {
  local src=$repo/$1 dst=$HOME/$2
  if [[ $(readlink "$dst") == "$src" ]]; then return; fi
  if [[ -e $dst || -L $dst ]]; then
    echo "スキップ: ~/$2 はすでにあります"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "リンク: ~/$2"
}

link bash/.bashrc .bashrc
link bash/.bash_profile .bash_profile
link git/config .config/git/config
link git/ignore .config/git/ignore
link .tigrc .tigrc
link nvim .config/nvim
link ghostty/config .config/ghostty/config
link mise/common.toml .config/mise/conf.d/common.toml

if [[ $(uname -s) == Darwin ]]; then
  # キーリピートを速くする
  defaults write -g KeyRepeat -int 1
  defaults write -g InitialKeyRepeat -int 10

  if ! command -v brew > /dev/null; then
    [[ -x /opt/homebrew/bin/brew ]] ||
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
  brew bundle --file=.Brewfile
fi

if command -v mise > /dev/null; then
  mise install
else
  echo "mise を入れてから、もう一度実行してください"
fi
