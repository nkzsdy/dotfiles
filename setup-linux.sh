#!/usr/bin/env bash
# Run manually from a reviewed checkout. No sudo or network operations.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
umask 077
[[ $(uname -s) == Linux && -f ~/.config/nvim/lazyvim.json ]] || {
  echo 'Requires Linux with an existing Omarchy LazyVim setup.' >&2
  exit 1
}
for src in linux/{bashrc,ghostty,slim.lua,jest.lua} bash/common.bash .tigrc git/{common,ignore} mise/common.toml \
  nvim/lua/config/{keymaps,options}.lua nvim/lua/plugins/{snacks,lsp,treesitter}.lua; do
  [[ -f $src ]] || { echo "Missing: $src" >&2; exit 1; }
done

mkdir -p ~/.local/state
backup=$(mktemp -d "$HOME/.local/state/dev-backup.XXXXXXXX")
echo "Backup: $backup"
(
  cd "$HOME"
  for path in .bashrc .tigrc .gitconfig .config/{git,ghostty,nvim,dev,mise}; do
    if [[ -e $path || -L $path ]]; then cp -a --parents "$path" "$backup/"; fi
  done
)
mkdir -p ~/src ~/.config/{dev,git,ghostty,mise/conf.d,nvim/lua/{config,plugins}}
ln -sfn "$PWD/linux/bashrc" ~/.config/dev/bashrc
ln -sfn "$PWD/bash/common.bash" ~/.config/dev/common.bash
ln -sfn "$PWD/git/common" ~/.config/dev/gitconfig
ln -sfn "$PWD/linux/ghostty" ~/.config/dev/ghostty
if [[ ! -e ~/.tigrc && ! -L ~/.tigrc ]]; then install -m 600 .tigrc ~/.tigrc; fi
append_once() {
  if [[ ! -f $1 ]] || ! grep -Fqx -- "$2" "$1"; then printf '\n%s\n' "$2" >> "$1"; fi
}
append_once ~/.bashrc '[[ ! -r ~/.config/dev/bashrc ]] || source ~/.config/dev/bashrc'
append_once ~/.config/ghostty/config 'config-file = ../dev/ghostty'
if ! git config --global --get-all include.path | grep -Fxq '~/.config/dev/gitconfig'; then
  git config --global --add include.path '~/.config/dev/gitconfig'
fi
if [[ ! -e ~/.config/git/ignore && ! -L ~/.config/git/ignore ]]; then
  ln -s "$PWD/git/ignore" ~/.config/git/ignore
fi

# Keep the machine's tool versions and install no tools.
mise_conf=$HOME/.config/mise/conf.d/common.toml
if [[ ! -e $mise_conf && ! -L $mise_conf ]]; then
  { echo '[settings]'; grep '^idiomatic_version_file_enable_tools =' mise/common.toml; } > "$mise_conf"
fi

nv=$HOME/.config/nvim
install -m 600 nvim/lua/config/keymaps.lua "$nv/lua/config/dev_keys.lua"
sed '/^opt\.\(swapfile\|backup\|writebackup\) = false/d' nvim/lua/config/options.lua > "$nv/lua/config/dev_options.lua"
append_once "$nv/lua/config/keymaps.lua" 'require("config.dev_keys")'
append_once "$nv/lua/config/options.lua" 'require("config.dev_options")'
for plugin in snacks lsp treesitter; do
  install -m 600 "nvim/lua/plugins/$plugin.lua" "$nv/lua/plugins/dev_$plugin.lua"
done
install -m 600 linux/slim.lua "$nv/lua/plugins/dev_slim.lua"
install -m 600 linux/jest.lua "$nv/lua/plugins/dev_jest.lua"
python - "$nv/lazyvim.json" <<'PY'
import json, pathlib, sys
path = pathlib.Path(sys.argv[1])
data = json.loads(path.read_text())
extras = data.setdefault("extras", [])
before = len(extras)
for name in ("lang.typescript", "test.core"):
    extra = "lazyvim.plugins.extras." + name
    if extra not in extras:
        extras.append(extra)
if len(extras) != before:
    path.write_text(json.dumps(data, indent=2) + "\n")
PY
