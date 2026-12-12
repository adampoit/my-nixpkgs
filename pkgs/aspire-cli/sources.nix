{
  platformPackages = {
    aarch64-darwin = {
      hash = "sha256-xz0TrjlfMWOmd40I+x5QumeQ47aAu7x9y3IPFFb51yU=";
      packageId = "aspire.cli.osx-arm64";
    };
    aarch64-linux = {
      hash = "sha256-fyJubbgkmzaaqOVcSKcUjtd1eQ7A66ddb0rxNn5G9uc=";
      packageId = "aspire.cli.linux-arm64";
    };
    x86_64-darwin = {
      hash = "sha256-/j7xPNlFVav7Lc/FRwEt3tWVEQYdludMHjoB/OaDTAY=";
      packageId = "aspire.cli.osx-x64";
    };
    x86_64-linux = {
      hash = "sha256-OQ67B6PCuCIcoLyy2P/GxflCT/dHmQFYCgzOfHhFTxo=";
      packageId = "aspire.cli.linux-x64";
    };
  };
  update = {
    packageId = "Aspire.Cli";
    strategy = "nuget-release";
  };
  version = "17.0.1";
}
