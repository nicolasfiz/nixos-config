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
    { pkgs, lib, ... }:
    {
      packages.niri =
        let
          config = pkgs.writeText "niri-config.kdl" (builtins.readFile ./config.kdl);
        in
        pkgs.writeShellScriptBin "niri" /* bash */ ''
          exec ${lib.getExe pkgs.niri} --config ${config} "$@"
        '';
    };
}
