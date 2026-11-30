#!/bin/sh
# Git checkout installer for the official v1.41 Beta headless package.
set -eu
[ "$(id -u)" -eq 0 ] || { echo 'Run this installer with sudo from your normal account.' >&2; exit 1; }
command -v curl >/dev/null || { echo 'Install curl first: sudo apt install curl' >&2; exit 1; }
command -v sha256sum >/dev/null || { echo 'sha256sum is required.' >&2; exit 1; }
rig_stage=$(mktemp -d /tmp/rellikrig-headless-install.XXXXXX)
trap 'rm -rf -- "$rig_stage"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
rig_archive=RellikRig-Headless-Linux-1.41-beta-r2-x86_64.tar.gz
rig_tree=RellikRig-Headless-Linux-1.41-beta-x86_64
curl --fail --location --proto '=https' --tlsv1.2 --output "$rig_stage/$rig_archive" "https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.41/$rig_archive"
printf '%s  %s\n' '4af3395e267edd2039814b64160485cd67f4479d511e87617d72cd5b96c47942' "$rig_stage/$rig_archive" | sha256sum -c -
tar -xzf "$rig_stage/$rig_archive" -C "$rig_stage"
cd "$rig_stage/$rig_tree"
sha256sum -c PACKAGE-SHA256SUMS
sh ./install.sh "$@"
