#!/usr/bin/env bash
# Recomputes one package's hashes after its version or revision changes.
# Renovate runs this for every package update; see renovate.json.
set -euo pipefail

name=${1:?usage: scripts/refresh-hashes.sh <package>}
cd "$(dirname "$0")/.."
sources=pkgs/$name/sources.nix
[[ -f $sources ]] || { echo "Unknown package: $name" >&2; exit 2; }

metadata() { nix eval --raw --file "$sources" --apply "$1"; }
system=$(nix eval --raw --impure --expr builtins.currentSystem)

refresh() {
	nix run --inputs-from . nixpkgs#nix-update -- \
		"legacyPackages.$system.updateTargets.$1" --flake --system "$system" \
		--override-filename "$sources" --version=skip "${@:2}"
}

# Renovate changes only the revision, so derive the snapshot date from it.
version=$(metadata 'd: d.version or ""')
if [[ $version == 0-unstable-* ]]; then
	flake=$(metadata 'd: "github:${d.source.owner}/${d.source.repo}/${d.source.rev}"')
	modified=$(nix eval --raw --impure --expr \
		"builtins.substring 0 8 (builtins.fetchTree (builtins.parseFlakeRef \"$flake\")).lastModifiedDate")
	sed -i.bak "s/$version/0-unstable-${modified:0:4}-${modified:4:2}-${modified:6:2}/" "$sources"
	rm "$sources.bak"
fi

if [[ $(metadata 'd: d.update.strategy') == nuget-release ]]; then
	platforms=$(metadata 'd: toString (builtins.attrNames (d.platformPackages or {}))')
	if [[ -z $platforms ]]; then
		refresh "$name" --src-only
	fi
	for platform in $platforms; do
		refresh "$name.$platform" --src-only
	done
else
	refresh "$name"
fi
