{
  description = "Desktop wallpapers sorted by season and time of day";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      # pkgs.wallpapers and pkgs.pick-wallpaper
      overlays.default = final: _prev: {
        wallpapers = final.callPackage ./package.nix { };
        pick-wallpaper = final.callPackage ./pick-wallpaper/package.nix { };
      };

      packages.${system} = {
        default = pkgs.callPackage ./package.nix { };
        pick-wallpaper = pkgs.callPackage ./pick-wallpaper/package.nix { };
      };
      checks.${system} = {
        wallpapers = self.packages.${system}.default;
        pick-wallpaper = self.packages.${system}.pick-wallpaper.tests.unit;
      };
      formatter.${system} = pkgs.nixfmt-tree;
    };
}
