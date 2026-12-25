{ stdenv, fetchurl }:
let
  # 每个平台一份资产：nix 按 stdenv.hostPlatform.system 选
  srcs = {
    "aarch64-darwin" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.5.0/spinip-0.5.0-aarch64-macos.tar.xz";
      sha256 = "83be6763d6a84df9f8dcc31d5e26f05880f5b66b8a422c67221caf1c839823f5";
    };
    "x86_64-darwin" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.5.0/spinip-0.5.0-x86_64-macos.tar.xz";
      sha256 = "d7a1ed49ab375703a20c8f41f943e421f6a00c6f159974e3594e42a17e199e52";
    };
    "aarch64-linux" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.5.0/spinip-0.5.0-aarch64-linux-gnu.tar.xz";
      sha256 = "6de047277a64c35e7faf91e207e086c9d46f5d237d5fdeab0b046a0418593a2e";
    };
    "x86_64-linux" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.5.0/spinip-0.5.0-x86_64-linux-gnu.tar.xz";
      sha256 = "5da005db1c0f778716ac010b3ba847c8dcb89e3ef35687395bc758459deb4946";
    };
  };
in
stdenv.mkDerivation {
  pname = "spinip";
  version = "0.5.0";

  src = fetchurl (srcs.${stdenv.hostPlatform.system} // {
    name = "spinip-0.5.0.tar.xz";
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
