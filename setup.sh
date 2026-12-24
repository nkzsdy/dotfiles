#!/bin/zsh

# modify key repeat settings
defaults write -g KeyRepeat -int 1
defaults write -g InitialKeyRepeat -int 10

# setup prezto
git clone --recursive https://github.com/sorin-ionescu/prezto.git "${ZDOTDIR:-$HOME}/.zprezto"
setopt EXTENDED_GLOB
for rcfile in "${ZDOTDIR:-$HOME}"/.zprezto/runcoms/^README.md(.N); do
  ln -s "$rcfile" "${ZDOTDIR:-$HOME}/.${rcfile:t}"
done

# setup homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
(echo; echo 'eval "$(/opt/homebrew/bin/brew shellenv)"') >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
brew upgrade
brew update

# install command line tools & applications
brew bundle

# link dotfiles
ln -s ~/dotfiles/bash/.bashrc            ~/.bashrc
ln -s ~/dotfiles/bash/.bash_profile      ~/.bash_profile
ln -s ~/dotfiles/zsh/.zshrc              ~/.zshrc
ln -s ~/dotfiles/zsh/.zprofile           ~/.zprofile
mkdir -p ~/.config/git
ln -s ~/dotfiles/git/config              ~/.config/git/config
ln -s ~/dotfiles/git/ignore              ~/.config/git/ignore
ln -s ~/dotfiles/.tigrc                  ~/.tigrc
ln -s ~/dotfiles/nvim/                   ~/.config/nvim
mkdir -p ~/.config/ghostty
ln -s ~/dotfiles/ghostty/config          ~/.config/ghostty/config
mkdir -p ~/.config/mise/conf.d
ln -s ~/dotfiles/mise/common.toml        ~/.config/mise/conf.d/common.toml

# clone my shell commands
git clone https://github.com/nkzsdy/mylocalbin.git ~/bin
