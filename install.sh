#!/usr/bin/env bash
set -euo pipefail

REPO="felinonino500-maker/env-oren"
BRANCH="main"
INSTALL_DIR="${HOME}/.local/bin"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/env-oren"
RAW_BASE="https://raw.githubusercontent.com/${REPO}/${BRANCH}"

command -v curl >/dev/null 2>&1 || { echo "curl dibutuhkan." >&2; exit 1; }
mkdir -p "$INSTALL_DIR" "$CONFIG_DIR"
curl -fsSL "$RAW_BASE/bin/env-oren" -o "$INSTALL_DIR/env-oren"
chmod 755 "$INSTALL_DIR/env-oren"
[ -e "$CONFIG_DIR/.env" ] || { umask 077; : > "$CONFIG_DIR/.env"; }
chmod 600 "$CONFIG_DIR/.env"

PROFILE="${HOME}/.bashrc"
SOURCE_LINE='[ -f "$HOME/.config/env-oren/.env" ] && set -a && . "$HOME/.config/env-oren/.env" && set +a'
if [ -f "$PROFILE" ] && ! grep -Fq 'env-oren/.env' "$PROFILE"; then
  printf '\n# env-oren: load saved environment variables\n%s\n' "$SOURCE_LINE" >> "$PROFILE"
elif [ ! -f "$PROFILE" ]; then
  printf '# env-oren: load saved environment variables\n%s\n' "$SOURCE_LINE" > "$PROFILE"
fi

case ":$PATH:" in *":$INSTALL_DIR:"*) ;; *) echo "Tambahkan ke PATH jika perlu: export PATH=\"\$HOME/.local/bin:\$PATH\"" ;; esac
printf 'env-oren terpasang di %s\nFile variable: %s\nBuka shell baru atau jalankan: source %s\n' "$INSTALL_DIR/env-oren" "$CONFIG_DIR/.env" "$PROFILE"
