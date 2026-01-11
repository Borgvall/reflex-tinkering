{
  description = "Reflex Tinkering Project";

  inputs = {
    reflex-platform.url = "github:reflex-frp/reflex-platform";
    nixpkgs.follows = "reflex-platform/nixpkgs";
  };

  outputs = { self, nixpkgs, reflex-platform }:
    let
      supportedSystems = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
      perSystem = nixpkgs.lib.genAttrs supportedSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          rp = reflex-platform.project.${system} ({ pkgs, ... }: {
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
          packages.default = rp.ghc.reflex-tinkering;
          packages.ghcjs = rp.ghcjs.reflex-tinkering;
          devShells.default = rp.shell {
            useWarp = true;
          };
          devShells.ghcjs = rp.shell {
            compiler = "ghcjs";
          };
        });
    in
    perSystem;
}
