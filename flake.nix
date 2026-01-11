{
  description = "Reflex Tinkering Project";

  inputs = {
    reflex-platform.url = "github:reflex-frp/reflex-platform";
    reflex-platform.flake = false;
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, reflex-platform }:
    let
      supportedSystems = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
      perSystem = nixpkgs.lib.genAttrs supportedSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          reflex = import reflex-platform { inherit system; };
          
          project = reflex.project ({ pkgs, ... }: {
            packages = {
              reflex-tinkering = ./.;
            };
            shellToolOverrides = self: super: {
              cabal-install = pkgs.haskellPackages.cabal-install;
            };
            shells = {
              ghc = [ "reflex-tinkering" ];
              ghcjs = [ "reflex-tinkering" ];
            };
          });
        in
        {
          # Packages
          packages.default = project.ghc.reflex-tinkering;
          packages.ghcjs = project.ghcjs.reflex-tinkering;
          
          # DevShells - Using the shell property directly from reflex-platform's project
          devShells.default = project.shell;
        });
    in
    perSystem;
}
