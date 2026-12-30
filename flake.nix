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
      # pkgs.wallpapers
      overlays.default = final: _prev: { wallpapers = final.callPackage ./package.nix { }; };

      packages.${system}.default = pkgs.callPackage ./package.nix { };
      checks.${system}.default = self.packages.${system}.default;
      formatter.${system} = pkgs.nixfmt-tree;
    };
}
