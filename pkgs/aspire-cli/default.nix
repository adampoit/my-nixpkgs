{
  buildDotnetGlobalTool,
  dependencies,
  dotnetCorePackages,
  lib,
  stdenv,
}: let
  dep = dependencies.aspire-cli;
  dotnet-sdk = dotnetCorePackages.sdk_10_0;
  platformPackage = dep.platformPackages.${stdenv.hostPlatform.system}
    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
in
  buildDotnetGlobalTool {
    pname = "aspire-cli";
    nugetName = platformPackage.packageId;
    inherit (dep) version;
    nugetHash = platformPackage.hash;
    inherit dotnet-sdk;
    # Aspire 17 packages the tool under tools/any. The SDK treats that TFM as
    # pre-.NET 6, so on arm64 macOS `dotnet tool install` asks NuGet for the
    # osx-x64 apphost.
    # https://github.com/dotnet/sdk/blob/release/10.0.1xx/src/Cli/dotnet/ShellShim/ShellShimTemplateFinder.cs
    nugetDeps = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) (
      lib.filter (pkg: pkg.pname == "Microsoft.NETCore.App.Host.osx-x64") dotnet-sdk.targetPackages.osx-x64
    );
    executables = "aspire";

    meta = {
      description = ".NET Aspire CLI";
      homepage = "https://learn.microsoft.com/dotnet/aspire/cli/overview";
      license = lib.licenses.mit;
      mainProgram = "aspire";
    };
  }
