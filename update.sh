#!/usr/bin/env bash
# Update the flake inputs, show what changes, switch, and commit flake.lock.
set -euo pipefail

cd "$(dirname "$(readlink -f "$0")")"

# Outside the dev shell (no direnv), rerun inside it
if ! command -v dix >/dev/null; then
	exec nix develop --command ./update.sh
fi

nix flake update
nixos-rebuild build --flake .
dix diff /run/current-system ./result

read -rp "Switch and commit? [y/N] " answer
if [[ $answer != [yY] ]]; then
	echo "Not switched. Undo the update with: git checkout flake.lock"
	exit 0
fi

sudo nixos-rebuild switch --flake .

# only flake.lock, whatever else is staged or modified
if ! git diff --quiet HEAD -- flake.lock; then
	git commit -m "Update flake" flake.lock
fi
