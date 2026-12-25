# macOS と Omarchy で共通の、対話シェルの設定

export EDITOR=nvim
export VISUAL=nvim

# 履歴。スペースで始まるコマンドは残さず、同じコマンドは新しいものだけを残す
HISTSIZE=1000000
HISTFILESIZE=1000000
HISTCONTROL=ignorespace:erasedups
shopt -s histappend
# 開いている端末どうしで履歴を共有する
_dev_sync_history() { history -a; history -n; }
if [[ " ${PROMPT_COMMAND[*]} " != *" _dev_sync_history "* ]]; then
  PROMPT_COMMAND+=(_dev_sync_history)
fi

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
alias la='ls -la'
# g でも git の補完を使う
if declare -F __git_complete > /dev/null; then __git_complete g git; fi

# Ctrl-] で ghq のリポジトリを選んで移動する
cdr() {
  local dir
  dir=$(ghq list -p | fzf --prompt='repositories > ') && cd -- "$dir"
}
bind '"\C-]": "\C-e\C-u cdr\C-m"'
