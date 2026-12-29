#!/usr/bin/env bash

set -euo pipefail

readonly DEFAULT_BROWSER="brave-browser.desktop"
readonly FAVORITE_APPS="['brave-browser.desktop', 'org.gnome.Nautilus.desktop', 'com.stremio.Stremio.desktop']"
readonly NAMI_FONTS_DIR="${HOME}/.local/state/nami/profile/share/fonts"
readonly USER_FONTS_DIR="${HOME}/.local/share/fonts"

if [[ -t 1 ]]; then
  readonly BOLD=$'\e[1m' GREEN=$'\e[32m' YELLOW=$'\e[33m' RED=$'\e[31m' RESET=$'\e[0m'
else
  readonly BOLD="" GREEN="" YELLOW="" RED="" RESET=""
fi

step() { printf '%s==>%s %s%s%s\n' "${BOLD}${GREEN}" "${RESET}" "${BOLD}" "$*" "${RESET}"; }
info() { printf '    %s\n' "$*"; }
warn() { printf '%s  ! %s%s\n' "${YELLOW}" "$*" "${RESET}" >&2; }
die()  { printf '%s  x %s%s\n' "${RED}" "$*" "${RESET}" >&2; exit 1; }

# ----------------------------------------------------------------- tasks ----

install_vscode_extensions() {
  step "Installing vscode extensions"
  if ! command -v code; then
    die "vscode (code) is not installed or was not found"
  fi
  
  yq -r '.extensions[]' "$(dirname "$0")/extensions.yaml" |
  while read -r extension; do
      code --install-extension "$extension"
  done
}

set_default_browser() {
  step "Setting Brave as default browser"
  xdg-settings set default-web-browser "${DEFAULT_BROWSER}"
}

set_dock_favorites() {
  step "Setting favorite apps in dock"
  gsettings set org.gnome.shell favorite-apps "${FAVORITE_APPS}"
}

fix_fonts() {
  step "Linking nami fonts so LibreOffice can see them"

  [[ -d "${NAMI_FONTS_DIR}" ]] || die "Nami fonts directory not found: ${NAMI_FONTS_DIR}"

  mkdir -p "${USER_FONTS_DIR}"
  ln -sfn "${NAMI_FONTS_DIR}" "${USER_FONTS_DIR}/nami"
  info "Linked ${USER_FONTS_DIR}/nami -> ${NAMI_FONTS_DIR}"

  fc-cache -f
  info "Font cache rebuilt"

  if pkill soffice; then
    info "Restarted LibreOffice (it will pick up the fonts next launch)"
  else
    info "LibreOffice was not running"
  fi
}

main() {
  set_default_browser
  set_dock_favorites
  fix_fonts

  printf '\n%sAll done.%s\n' "${BOLD}${GREEN}" "${RESET}"
}

main "$@"
