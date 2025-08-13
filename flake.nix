{
  description = "A flake for the CCTV Viewer application";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      # The package is defined by calling our default.nix recipe
      packages.${system}.default = pkgs.callPackage ./default.nix { };

      # This makes it runnable with 'nix run'
      apps.${system}.default = {
        type = "app";
        program = "${self.packages.${system}.default}/bin/cctv-viewer";
      };
    };
}
