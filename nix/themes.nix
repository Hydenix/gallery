# The gallery. Every theme is a file in ../themes; they are plain Nix
# (not flake-parts modules), which is why they live outside ./nix.
{ ... }:
let
  # A set of every theme, built with the given package set.
  themes = pkgs: import ../themes { inherit pkgs; };
  # `callPackage` adds `override` helpers to the set; they are not themes.
  onlyThemes = set: removeAttrs set [ "override" "overrideDerivation" ];
in
{
  # For consumers that build the themes with their own nixpkgs:
  #   nixpkgs.overlays = [ inputs.hydenix-themes.overlays.default ];
  # then `pkgs.hydenix-themes."Bad Blood"`.
  flake.overlays.default = final: _prev: { hydenix-themes = onlyThemes (themes final); };

  # Theme names contain spaces, so they go in `legacyPackages`, not `packages`:
  #   nix build '.#themes."Bad Blood"'
  perSystem =
    { pkgs, ... }:
    {
      legacyPackages.themes = onlyThemes (themes pkgs);
    };
}
