#!/usr/bin/env bash
# Run manually from a reviewed checkout. No sudo or network operations.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
umask 077
[[ $(uname -s) == Linux && -f ~/.config/nvim/lazyvim.json ]] || {
  echo 'Requires Linux with an existing Omarchy LazyVim setup.' >&2
  exit 1
}
backup=$(mktemp -d "$HOME/.local/state/dev-backup.XXXXXXXX")
echo "Backup: $backup"
(cd "$HOME" && cp -a --parents .bashrc .config/{git,ghostty,nvim} "$backup/")
if [[ -e ~/.tigrc ]]; then cp -a ~/.tigrc "$backup/"; fi
mkdir -p ~/src ~/.config/dev
cp -a ~/.config/dev "$backup/"
install -m 600 linux/{bashrc,gitconfig,ghostty} ~/.config/dev/
install -m 600 .tigrc ~/.tigrc
append_once() {
  if ! grep -Fqx -- "$2" "$1"; then printf '\n%s\n' "$2" >> "$1"; fi
}
append_once ~/.bashrc '[[ ! -r ~/.config/dev/bashrc ]] || source ~/.config/dev/bashrc'
append_once ~/.config/ghostty/config 'config-file = ../dev/ghostty'
if ! git config --global --get-all include.path | grep -Fxq '~/.config/dev/gitconfig'; then
  git config --global --add include.path '~/.config/dev/gitconfig'
fi
nv=$HOME/.config/nvim
install -m 600 nvim/lua/config/keymaps.lua "$nv/lua/config/dev_keys.lua"
sed '/^opt\.\(swapfile\|backup\|writebackup\) = false/d' nvim/lua/config/options.lua > "$nv/lua/config/dev_options.lua"
append_once "$nv/lua/config/keymaps.lua" 'require("config.dev_keys")'
append_once "$nv/lua/config/options.lua" 'require("config.dev_options")'
for plugin in snacks slim; do
  install -m 600 "nvim/lua/plugins/$plugin.lua" "$nv/lua/plugins/dev_$plugin.lua"
done
install -m 600 linux/jest.lua "$nv/lua/plugins/dev_jest.lua"
python - "$nv/lazyvim.json" <<'PY'
import json, pathlib, sys
path = pathlib.Path(sys.argv[1])
data = json.loads(path.read_text())
extras = data.setdefault("extras", [])
for name in ("lang.typescript", "test.core"):
    extra = "lazyvim.plugins.extras." + name
    if extra not in extras:
        extras.append(extra)
path.write_text(json.dumps(data, indent=2) + "\n")
PY
