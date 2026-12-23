{ stdenv, fetchurl }:
let
  # 每个平台一份资产：nix 按 stdenv.hostPlatform.system 选
  srcs = {
    "aarch64-darwin" = {
      url = "https://github.com/ljh-sh/zhhz/releases/download/v0.8.4/zhhz-aarch64-apple-darwin.tar.xz";
      sha256 = "b27740bca6be75edfe5112ff3d1bf2de917d9e6c9c3bb66f005f96bc8ff622a5";
    };
    "x86_64-darwin" = {
      url = "https://github.com/ljh-sh/zhhz/releases/download/v0.8.4/zhhz-x86_64-apple-darwin.tar.xz";
      sha256 = "8b41510fe6d49b8cc359481642401a08e2e70b4a2b16858fb77e163cd58cecdc";
    };
    "aarch64-linux" = {
      url = "https://github.com/ljh-sh/zhhz/releases/download/v0.8.4/zhhz-aarch64-unknown-linux-musl.tar.xz";
      sha256 = "ab7902f523bfeb2f01c045b3f6d155ac38f7b6f8bcd87724c3efb14052b7b700";
    };
    "x86_64-linux" = {
      url = "https://github.com/ljh-sh/zhhz/releases/download/v0.8.4/zhhz-x86_64-unknown-linux-musl.tar.xz";
      sha256 = "f935739b5c3f090595db0886ce15ea54ad0a6434b5b2a8e935bd55b2dcd7bcfd";
    };
  };
in
stdenv.mkDerivation {
  pname = "zhhz";
  version = "0.8.4";

  src = fetchurl (srcs.${stdenv.hostPlatform.system} // {
    name = "zhhz-0.8.4.tar.xz";
  });

  # 自己解包：nix 默认的 unpackPhase 要求解出来有目录，单文件 tarball 会被判失败
  unpackPhase = ''
    mkdir -p unpack
    tar -xf $src -C unpack
  '';

  installPhase = ''
    mkdir -p $out/bin
    # 三种上游布局都认（bin/<名> / <目录>/<名> / <名>）
    exe=$(find unpack -type f -name "zhhz" ! -name '._*' | head -1)
    [ -n "$exe" ] || exe=$(find unpack -type f -perm -u+x ! -name '._*' | head -1)
    cp "$exe" $out/bin/zhhz
    chmod +x $out/bin/zhhz
  '';

  meta = {
    description = "Self-contained Simplified/Traditional Chinese converter — a pure-Rust OpenCC reimplementation.";
    homepage = "https://github.com/ljh-sh/zhhz";
    license = "Apache-2.0";
  };
}
