# macOS と Linux で共通の bash の設定

# PATH の先頭か末尾に追加する（入っていれば何もしない）
path_prepend() { [[ ":$PATH:" == *":$1:"* ]] || PATH="$1:$PATH"; }
path_append() { [[ ":$PATH:" == *":$1:"* ]] || PATH="$PATH:$1"; }

# Homebrew（macOS）
if [[ -x /opt/homebrew/bin/brew ]]; then
  path_prepend /opt/homebrew/sbin
  path_prepend /opt/homebrew/bin
fi
path_append "$HOME/.local/bin"
# mise で入れたツールを、対話シェル以外からも使えるようにする
path_prepend "$HOME/.local/share/mise/shims"
export PATH

export LANG=ja_JP.UTF-8
export EDITOR=nvim
export VISUAL=nvim

# この端末だけの設定（dotfiles では管理しない）
if [[ -r ~/.bashrc.local ]]; then source ~/.bashrc.local; fi

# ここから下は、対話シェルだけの設定
[[ $- == *i* ]] || return 0

# 履歴。スペースで始まるコマンドは残さず、同じコマンドは新しいものだけを残す
HISTSIZE=1000000
HISTFILESIZE=1000000
HISTCONTROL=ignorespace:erasedups
shopt -s histappend

# 補完と、プロンプトに出す Git のブランチ
for f in \
  /opt/homebrew/etc/profile.d/bash_completion.sh \
  /opt/homebrew/etc/bash_completion.d/git-prompt.sh \
  /usr/share/bash-completion/bash_completion \
  /usr/share/git/completion/git-prompt.sh; do
  if [[ -r $f ]]; then source "$f"; fi
done
unset f
bind 'set completion-ignore-case on'
bind 'set show-all-if-ambiguous on'
bind 'set colored-stats on'
# 上下キーで、入力した文字から始まる履歴を探す
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

alias e='nvim'
alias d='docker'
alias dc='docker compose'
alias g='git'
alias t='tig'
alias ls='ls --color=auto'
alias ll='ls -lh'
alias la='ls -lhA'
# g でも git の補完を使う
if declare -F __git_complete > /dev/null; then __git_complete g git; fi

# Ctrl-r で履歴を、Ctrl-] で ghq のリポジトリを選ぶ
command -v fzf > /dev/null && eval "$(fzf --bash)"
cdr() {
  local dir
  dir=$(ghq list -p | fzf --prompt='repositories > ') && cd -- "$dir"
}
bind '"\C-]": "\C-e\C-u cdr\C-m"'

# プロンプト: ディレクトリ (ブランチ) ❯
if declare -F __git_ps1 > /dev/null; then
  PS1='\[\e[34m\]\w\[\e[32m\]$(__git_ps1 " (%s)")\[\e[0m\] ❯ '
else
  PS1='\[\e[34m\]\w\[\e[0m\] ❯ '
fi

command -v mise > /dev/null && eval "$(mise activate bash)"
