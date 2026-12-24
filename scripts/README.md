# Scripts

## Dependency updates

[Renovate](https://docs.renovatebot.com/) makes every update: GitHub Actions, `flake.lock`, and the packages in `pkgs/`. [`renovate.json`](../renovate.json) holds the rules. Each package gets its own pull request, which Renovate merges once CI passes.

Renovate finds versions but cannot compute Nix hashes, so it runs `refresh-hashes.sh` after changing a package. If that fails, the pull request gets a red `renovate/artifacts` status and is not merged.

To update a package by hand, edit its version or revision, then run:

```bash
./scripts/refresh-hashes.sh octoscope
```

### Package layout

- `pkgs/<name>/sources.nix` contains one dependency's pins and update strategy. Renovate matches the text of these files, so keep the attribute order of an existing package with the same strategy.
- `pkgs/dependencies.nix` imports those files, preserving the metadata consumed by package definitions and `lib.neovimPlugins` / `lib.weztermPlugins`.
- `legacyPackages.<system>.updateTargets` exposes derivations for [nix-update](https://github.com/Mic92/nix-update), which computes the hashes. Plugin metadata and the `skills-ref` subdirectory use full-repository source targets; NuGet tools use their actual package downloads.

Do not combine multiple packages' pins in one file: nix-update uses textual replacement.

### Update strategies

- `github-release`, `nuget-release`, `pypi-release`: follow stable releases that are at least five days old. `packageRules` in `renovate.json` limits versions, such as .NET 8 for `dotnet-counters`.
- `github-branch`: follow the latest commit on `branch`. A `0-unstable-<date>` version follows the commit date.
- `manual`: never updated by Renovate.

`update.upstream.ignore = true` excludes intentionally out-of-tree packages from the upstream check below.

### Formatting

```bash
nix develop --command alejandra pkgs flake.nix
```

## sync-upstream-issues.cs

Maintains per-package issues for packages that appear to exist in upstream nixpkgs, using `.#lib.upstreamAvailability.<system>`. `.github/workflows/sync-upstream-issues.yml` runs it daily. Requires .NET 10 or later and `gh` authentication.

```bash
./scripts/sync-upstream-issues.cs --dry-run
```
