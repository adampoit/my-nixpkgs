{
  platformPackages = {
    aarch64-darwin = {
      hash = "sha256-qu6rHGOoHORofNASfcfDPYI024o8xok3AcRySa1XS+g=";
      packageId = "aspire.cli.osx-arm64";
    };
    aarch64-linux = {
      hash = "sha256-kNUBMp2exrw+vNDC5NuSbNkeUDUt3YPxfXpbvbXdPnY=";
      packageId = "aspire.cli.linux-arm64";
    };
    x86_64-darwin = {
      hash = "sha256-4o9/d8XwwlGezc2LMi8SHNZchXumahxgpjoWlQF6cCw=";
      packageId = "aspire.cli.osx-x64";
    };
    x86_64-linux = {
      hash = "sha256-xemw0nAd41BAAAhqaSd/bBmRa12n9vkZZ+Ou/xXaDIg=";
      packageId = "aspire.cli.linux-x64";
    };
  };
  update = {
    packageId = "Aspire.Cli";
    strategy = "nuget-release";
  };
  version = "17.0.2";
}
