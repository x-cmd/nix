{ stdenv, fetchurl }:
let
  # 每个平台一份资产：nix 按 stdenv.hostPlatform.system 选
  srcs = {
    "aarch64-darwin" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.4.1/spinip-0.5.0-aarch64-macos.tar.xz";
      sha256 = "38544a37b6c97b3044453b388685a7eba66f3558e7a2538164a685e849f998c7";
    };
    "x86_64-darwin" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.4.1/spinip-0.5.0-x86_64-macos.tar.xz";
      sha256 = "8b00812cd560de9fae71d67ce59d8d21e4c0628b414efd7709ec337bb34dad58";
    };
    "aarch64-linux" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.4.1/spinip-0.5.0-aarch64-linux-gnu.tar.xz";
      sha256 = "35b13e1e742c693baf9cd45a37ba82c3e88460c812b200de40fd022c14c1fcab";
    };
    "x86_64-linux" = {
      url = "https://github.com/spinip/spinip/releases/download/v0.4.1/spinip-0.5.0-x86_64-linux-gnu.tar.xz";
      sha256 = "8ddc7ea8ab623eaabfffabd44afd702fd8a600177fccbc17d97610c85a6742a6";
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
