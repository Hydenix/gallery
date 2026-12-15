# The gallery. Every HyDE theme is a file in ../themes and every SDDM theme
# one in ../sddm; they are plain Nix (not flake-parts modules), which is why
# they live outside ./nix.
{ ... }:
let
  # A set of every theme, built with the given package set.
  themes = pkgs: import ../themes { inherit pkgs; };
  sddmThemes = pkgs: import ../sddm { inherit pkgs; };
  # `callPackage` adds `override` helpers to the set; they are not themes.
  onlyThemes = set: removeAttrs set [ "override" "overrideDerivation" ];
in
{
  # For consumers that build the themes with their own nixpkgs:
  #   nixpkgs.overlays = [ inputs.gallery-themes.overlays.default ];
  # then `pkgs.gallery-themes."Bad Blood"`.
  flake.overlays.default = final: _prev: {
    gallery-themes = onlyThemes (themes final);
    gallery-sddm-theme = onlyThemes (sddmThemes final);
  };

  # Theme names contain spaces, so they go in `legacyPackages`, not `packages`:
  #   nix build '.#themes."Bad Blood"'
  perSystem =
    { pkgs, ... }:
    {
      legacyPackages = {
        themes = onlyThemes (themes pkgs);
        sddm-themes = onlyThemes (sddmThemes pkgs);
      };
    };
}
