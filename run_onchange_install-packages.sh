#!/usr/bin/env bash
set -euo pipefail

REPO_PKGS=(
  obsidian
  syncthing
  tailscale
  filelight
  xournalpp
  telegram-desktop
  dolphin
)

AUR_PKGS=(
  brave-bin
  visual-studio-code-bin
  ttf-meslo-nerd
)

sudo pacman -Syu --needed --noconfirm "${REPO_PKGS[@]}"

if ! command -v paru >/dev/null 2>&1; then
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT
  sudo pacman -S --needed --noconfirm base-devel git
  git clone https://aur.archlinux.org/paru.git "$TMP_DIR/paru"
  (cd "$TMP_DIR/paru" && makepkg -si --noconfirm)
fi

paru -Syu --needed --noconfirm "${AUR_PKGS[@]}"