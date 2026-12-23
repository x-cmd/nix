{
  description = "x-cmd pkg products";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: {
        zhhz = f.callPackage ./packages/zhhz.nix { };
      });
    in {
      packages = forAllSystems;
      apps = forAllSystems (system:
        let
          flake = self.packages.${system};
        in {
          zhhz = {
            type = "app";
            program = "${flake.zhhz.bin}/zhhz";
          };
        });
    };
}
