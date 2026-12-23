{ stdenv, fetchurl }:
let
  # 每个平台一份资产：nix 按 stdenv.hostPlatform.system 选
  srcs = {
    "aarch64-darwin" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.3.0/spinip-0.3.0-aarch64-macos.tar.xz";
      sha256 = "2360aa3870c78abb98f2c616f0e5446c8940b4a2e51d24a25e30415df34a01e6";
    };
    "x86_64-darwin" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.3.0/spinip-0.3.0-x86_64-macos.tar.xz";
      sha256 = "c7ee76aafc82a3aceb24c626e9a87db99beef4f3593fd8ff37d96e8437f2a144";
    };
    "aarch64-linux" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.3.0/spinip-0.3.0-aarch64-linux-gnu.tar.xz";
      sha256 = "b7902f3cab3845d8dee4fa784cc0a1e36e35aa7016024024b089108b94ab0fa1";
    };
    "x86_64-linux" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.3.0/spinip-0.3.0-x86_64-linux-gnu.tar.xz";
      sha256 = "6120996d81ce39e814a94dbf5e884dbb0b3e080d4c41e3aabf0107ac43b3786e";
    };
  };
in
stdenv.mkDerivation {
  pname = "spinip";
  version = "0.3.0";

  src = fetchurl (srcs.${stdenv.hostPlatform.system} // {
    name = "spinip-0.3.0.tar.xz";
  });

  # 自己解包：nix 默认的 unpackPhase 要求解出来有目录，单文件 tarball 会被判失败
  unpackPhase = ''
    mkdir -p unpack
    tar -xf $src -C unpack
  '';

  installPhase = ''
    mkdir -p $out/bin
    # 三种上游布局都认（bin/<名> / <目录>/<名> / <名>）
    exe=$(find unpack -type f -name "spinip" ! -name '._*' | head -1)
    [ -n "$exe" ] || exe=$(find unpack -type f -perm -u+x ! -name '._*' | head -1)
    cp "$exe" $out/bin/spinip
    chmod +x $out/bin/spinip
  '';

  meta = {
    description = "Speed-pin the fastest edge IPs to your /etc/hosts — a zero-daemon Zig CLI.";
    homepage = "https://github.com/spinip/spinip";
    license = "MIT";
  };
}
