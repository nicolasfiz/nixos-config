{ self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.niri;
  flake.nixosModules.niri = {
    programs.niri.enable = true;
  };

  flake.homeModules.desktop = self.homeModules.niri;
  flake.homeModules.niri = {
    wayland.windowManager.niri = {
      enable = true;
      # NixOS owns the session units and desktop portals.
      systemd.enable = false;
      portalPackage = null;
      extraConfig = builtins.readFile ./config.kdl;
    };

    xdg.configFile."niri/config.kdl".force = true;
  };

  perSystem =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    {
      packages.niri = pkgs.writeShellScriptBin "niri" /* bash */ ''
        # A leading --config would prevent Niri from parsing subcommands.
        export NIRI_CONFIG=${./config.kdl}
        exec ${lib.getExe pkgs.niri} "$@"
      '';

      checks.niri-config = pkgs.runCommand "check-niri-config" { } /* bash */ ''
        ${lib.getExe config.packages.niri} validate
        touch "$out"
      '';
    };
}
