{
  description = "Audit LLM API tokens and usage — reports what each token costs and where it is spent.";
  homepage = "https://github.com/ljh-sh/token-actuary";
  license = "Apache-2.0";
  version = "0.1.2";
}

stdenv.mkDerivation {
  pname = "token-actuary";
  version = "0.1.2";

  srcs = [
    {
      url = "https://github.com/ljh-sh/token-actuary/releases/download/v0.1.2/token-actuary-darwin-arm64.tar.xz";
      sha256 = "9ef7ed5afdd36e03a36c30dd55b31ad55df3306be6632318e170fb74d19834b1";
      system = "aarch64-darwin";
    }
    {
      url = "https://github.com/ljh-sh/token-actuary/releases/download/v0.1.2/token-actuary-darwin-x64.tar.xz";
      sha256 = "02761a13cf4e6ec8a519bb5608d08edabbe070ebdac39c14e6d8b59e829daa1c";
      system = "x86_64-darwin";
    }
    {
      url = "https://github.com/ljh-sh/token-actuary/releases/download/v0.1.2/token-actuary-linux-arm64.tar.xz";
      sha256 = "98440f5c271b7ad380bdda9f38738bfe26349eb483505ebe13bf58ff9d84be34";
      system = "aarch64-linux";
    }
    {
      url = "https://github.com/ljh-sh/token-actuary/releases/download/v0.1.2/token-actuary-linux-x64.tar.xz";
      sha256 = "de654bc85fff5ce02efa3217da9a1c70983b2286c128e4c41d8d33fd414b9d3c";
      system = "x86_64-linux";
    }
  ];

  # 归档里是单文件 token-actuary-<plat>
  unpackPhase = ''
    tar -xf $src

  installPhase = ''
    mkdir -p $out/bin
    cp token-actuary-* $out/bin/token-actuary
    chmod +x $out/bin/token-actuary

  meta = {
    homepage = "https://github.com/ljh-sh/token-actuary";
    license = "Apache-2.0";
  };
}
