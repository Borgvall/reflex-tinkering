{
  description = "Reflex Tinkering Project";

  inputs = {
    reflex-platform.url = "github:reflex-frp/reflex-platform";
    reflex-platform.flake = false;
    # We follow the nixpkgs version used by reflex-platform to ensure compatibility
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, reflex-platform, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        # Use the platform's internal nixpkgs
        reflex = import reflex-platform { inherit system; };
        pkgs = reflex.nixpkgs;
        
        project = reflex.project ({ pkgs, ... }: {
          packages = {
            reflex-tinkering = ./.;
          };
          shellToolOverrides = self: super: {
            # Now cabal-install comes from the same pkgs as the platform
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
