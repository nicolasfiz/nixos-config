{ inputs, self, ... }:
{
  flake.homeModules.development = self.homeModules.t3code;
  flake.homeModules.t3code =
    { pkgs, ... }:
    let
      system = pkgs.stdenv.hostPlatform.system;
    in
    {
      home.packages = [
        (inputs.t3code-nix.packages.${system}.t3code.override {
          providers = [ inputs.codex-cli-nix.packages.${system}.codex ];
          withCli = true;
          withPreviewBrowser = false;
          telemetry = false;
          updateCheck = false;
        })
      ];
    };
}
