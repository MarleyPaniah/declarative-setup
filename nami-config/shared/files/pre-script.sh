#!/usr/bin/env bash

set -euo pipefail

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

install_nscd() {
  # Necessary as some apps do not use the machine's DNS daemon
  step "Installing nscd"
  sudo apt install nscd
  sudo systemctl enable --now nscd
}

main() {
  install_nscd

  printf '\n%sAll done.%s\n' "${BOLD}${GREEN}" "${RESET}"
}

main "$@"
