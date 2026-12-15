# hydenix-themes

The community HyDE themes ([HyDE-Project/hyde-gallery](https://github.com/HyDE-Project/hyde-gallery)),
and the SDDM themes, packaged for [hydenix](https://github.com/ClementBobin/hydenix). Split out of
`hydenix/sources/themes` so the daily theme-update PRs no longer touch hydenix.

Layout (flake-parts + import-tree + tack, like the other repos):

```
themes/               one .nix per theme, default.nix maps display name -> theme
themes/utils/         mkTheme.nix, the builder every theme uses
sddm/                 SDDM themes (default.nix, agency.nix, utils/mkSddmTheme.nix)
scripts/update-*.sh   bump rev + sha256 of every theme (run daily by CI)
nix/                  flake-parts modules (import-tree); themes.nix exposes the outputs
.tack/                pins (nixpkgs, flake-parts, import-tree)
```

## Use

```sh
nix build '.#themes."Bad Blood"'        # one theme
nix build .#sddm-themes.Agency
nix eval --apply builtins.attrNames .#themes   # list them
```

As an overlay: `overlays.default` adds `pkgs.hydenix-themes` and `pkgs.hydenix-sddm-theme` (attrsets
name -> package). hydenix imports `themes/` and `sddm/` directly with its own nixpkgs.

## Add or update a theme

Copy an existing `themes/<Name>.nix`, change `name`, `rev`, `homepage`, add it to
`themes/default.nix`, and run `scripts/update-themes.sh` (or let CI do it).
