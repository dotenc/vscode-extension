#!/usr/bin/env bash
set -euo pipefail

unset DOTENC_PRIVATE_KEY_BASE64 DOTENC_PRIVATE_KEY DOTENC_PRIVATE_KEY_PASSPHRASE

pre_release="$1"
vsix="$2"
: "${VSCE_PAT:?Set VSCE_PAT in the dotenc marketplace environment}"
: "${OVSX_PAT:?Set OVSX_PAT in the dotenc marketplace environment}"
test -s "$vsix"

mask_token() {
  local token="$1"
  token="${token//%/%25}"
  token="${token//$'\r'/%0D}"
  token="${token//$'\n'/%0A}"
  printf '::add-mask::%s\n' "$token"
}

mask_token "$VSCE_PAT"
mask_token "$OVSX_PAT"

flags=(--skip-duplicate --packagePath "$vsix")
if [[ "$pre_release" == "true" ]]; then
  flags+=(--pre-release)
fi

env -u OVSX_PAT bun x --no-install vsce publish "${flags[@]}"
env -u VSCE_PAT bun x --no-install ovsx publish "${flags[@]}"
