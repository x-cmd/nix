{
  description = "x-cmd pkg products";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: {
        zhhz = f.callPackage ./packages/zhhz.nix { };
        spinip = f.callPackage ./packages/spinip.nix { };
        token-actuary = f.callPackage ./packages/token-actuary.nix { };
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
          spinip = {
            type = "app";
            program = "${flake.spinip.bin}/spinip";
          };
          token-actuary = {
            type = "app";
            program = "${flake.token-actuary.bin}/token-actuary";
          };
        });
    };
}
