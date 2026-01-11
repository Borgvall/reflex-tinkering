{
  description = "Reflex Tinkering Project";

  inputs = {
    reflex-platform.url = "github:reflex-frp/reflex-platform";
    reflex-platform.flake = false;
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, reflex-platform, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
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
        packages = {
          default = project.ghc.reflex-tinkering;
          ghcjs = project.ghcjs.reflex-tinkering;
        };

        devShells = {
          default = project.ghc.reflex-tinkering.env;
          ghcjs = project.ghcjs.reflex-tinkering.env;
        };
      }
    );
}
