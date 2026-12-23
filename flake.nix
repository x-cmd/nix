{
  description = "x-cmd pkg products";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      # genAttrs 而不是自己写映射 —— packages 必须是 attrset：
      # 直接写 "packages = forAllSystems" 会把**函数**当 outputs，于是 packages 是空的
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      # 每个系统用自己的 nixpkgs —— 包里的资产按 stdenv.hostPlatform.system 选
      packages = forAllSystems (system:
        let pkgs = import nixpkgs { inherit system; };
        in {
          zhhz = pkgs.callPackage ./packages/zhhz.nix { };
          spinip = pkgs.callPackage ./packages/spinip.nix { };
          token-actuary = pkgs.callPackage ./packages/token-actuary.nix { };
        });
      apps = forAllSystems (system:
        let
          flake = self.packages.${system};
        in {
          zhhz = {
            type = "app";
            program = "${flake.zhhz}/bin/zhhz";
          };
          spinip = {
            type = "app";
            program = "${flake.spinip}/bin/spinip";
          };
          token-actuary = {
            type = "app";
            program = "${flake.token-actuary}/bin/token-actuary";
          };
        });
    };
}
