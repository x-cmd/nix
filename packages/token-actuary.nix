{ stdenv, fetchurl }:
let
  # 每个平台一份资产：nix 按 stdenv.hostPlatform.system 选
  srcs = {
    "aarch64-darwin" = {
      url = "https://github.com/ljh-sh/token-actuary/releases/download/v0.1.2/token-actuary-darwin-arm64.tar.xz";
      sha256 = "9ef7ed5afdd36e03a36c30dd55b31ad55df3306be6632318e170fb74d19834b1";
    };
    "x86_64-darwin" = {
      url = "https://github.com/ljh-sh/token-actuary/releases/download/v0.1.2/token-actuary-darwin-x64.tar.xz";
      sha256 = "02761a13cf4e6ec8a519bb5608d08edabbe070ebdac39c14e6d8b59e829daa1c";
    };
    "aarch64-linux" = {
      url = "https://github.com/ljh-sh/token-actuary/releases/download/v0.1.2/token-actuary-linux-arm64.tar.xz";
      sha256 = "98440f5c271b7ad380bdda9f38738bfe26349eb483505ebe13bf58ff9d84be34";
    };
    "x86_64-linux" = {
      url = "https://github.com/ljh-sh/token-actuary/releases/download/v0.1.2/token-actuary-linux-x64.tar.xz";
      sha256 = "de654bc85fff5ce02efa3217da9a1c70983b2286c128e4c41d8d33fd414b9d3c";
    };
  };
in
stdenv.mkDerivation {
  pname = "token-actuary";
  version = "0.1.2";

  src = fetchurl (srcs.${stdenv.hostPlatform.system} // {
    name = "token-actuary-0.1.2.tar.xz";
  });

  installPhase = ''
    mkdir -p $out/bin
    # 解包后 cwd 就是 source root（顶层目录已被吃掉）⇒ 用 find 找，别写死路径
    exe=$(find . -type f -name "token-actuary*" ! -name '._*' | head -1)
    [ -n "$exe" ] || exe=$(find . -type f -perm -u+x ! -name '._*' | head -1)
    cp "$exe" $out/bin/token-actuary
    chmod +x $out/bin/token-actuary
  '';

  meta = {
    description = "Audit LLM API tokens and usage — reports what each token costs and where it is spent.";
    homepage = "https://github.com/ljh-sh/token-actuary";
    license = "Apache-2.0";
  };
}
