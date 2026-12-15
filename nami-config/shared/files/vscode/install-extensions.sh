#!/usr/bin/env bash
set -euo pipefail

yq -r '.extensions[]' "$(dirname "$0")/extensions.yaml" |
while read -r extension; do
    code --install-extension "$extension"
done
