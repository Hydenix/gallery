{
  perSystem =
    { pkgs, ... }:
    {
      devShells.default = pkgs.mkShell {
        packages = [
          pkgs.nixfmt
          pkgs.tack
          # for scripts/update-themes.sh
          pkgs.nix-prefetch-git
          pkgs.git
        ];
      };
    };
}
