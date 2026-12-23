{
  description = "Self-contained Simplified/Traditional Chinese converter — a pure-Rust OpenCC reimplementation.";
  homepage = "https://github.com/ljh-sh/zhhz";
  license = "Apache-2.0";
  version = "0.8.4";
}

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
    name = "${pname}-${version}.tar.xz";
  });

  installPhase = ''
    mkdir -p $out/bin
    cp bin/zhhz $out/bin/
    chmod +x $out/bin/zhhz
  '';

  meta = {
    homepage = "https://github.com/ljh-sh/zhhz";
    license = "Apache-2.0";
  };
}
