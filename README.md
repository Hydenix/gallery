<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=gallery&amp;subtitle=HyDE+themes+packaged+with+Nix&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/gallery"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/gallery/stars.svg" /></a>
  <a href="https://github.com/Hydenix/gallery/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/gallery/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/gallery/blob/HEAD/LICENSE"><img alt="License" src="https://shieldcn.dev/github/Hydenix/gallery/license.svg" /></a>
  <a href="https://github.com/Hydenix/gallery/actions/workflows/check.yml"><img alt="CI status" src="https://github.com/Hydenix/gallery/actions/workflows/check.yml/badge.svg" /></a>
</p>

## Overview

The community HyDE themes from [hyde-gallery](https://github.com/HyDE-Project/hyde-gallery), plus SDDM themes, packaged for [hydenix](https://github.com/Hydenix/shell).

- 🎨 69 desktop themes
- 🔒 SDDM login themes
- 🔄 Theme revisions updated daily by CI

## Usage

```sh
nix build 'github:Hydenix/gallery#themes."Bad Blood"'        # one theme
nix build github:Hydenix/gallery#sddm-themes.Agency
# from a clone: list every theme
nix eval --apply builtins.attrNames .#themes
```

`overlays.default` adds `pkgs.gallery-themes` and `pkgs.gallery-sddm-theme` (attribute sets of name to package).

## Use it in your config

`overlays.default` builds the themes with your own nixpkgs.

### With flakes (`flake.lock`)

```nix
# flake.nix
inputs.gallery.url = "github:Hydenix/gallery";
```

```sh
nix flake lock
nix flake update gallery   # later: newest themes
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.gallery]
url = "github:Hydenix/gallery"
```

```sh
tack update gallery
```

### Add the overlay

```nix
{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [ inputs.gallery.overlays.default ];
  # then: pkgs.gallery-themes."Bad Blood"
}
```

## Layout

| Path | Purpose |
| --- | --- |
| `themes/` | one `.nix` per theme; `default.nix` maps display name to theme |
| `themes/utils/` | `mkTheme.nix`, the builder every theme uses |
| `sddm/` | SDDM themes and their builder |
| `scripts/update-*.sh` | bump `rev` and `sha256` of every theme |
| `nix/` | flake-parts modules that expose the outputs |
| `.tack/` | pinned inputs |

## Add or update a theme

1. Copy an existing `themes/<Name>.nix` and change `name`, `rev` and `homepage`.
2. Add it to `themes/default.nix`.
3. Run `scripts/update-themes.sh`, or let CI do it.

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

## License

See [LICENSE](./LICENSE). Each theme keeps its own upstream license.

<p align="center">
  <a href="https://github.com/Hydenix/gallery/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/gallery.svg?mode=dark" /></a>
</p>
