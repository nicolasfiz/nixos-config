{ self, inputs, ... }:
{
  flake.homeModules.bmo = {
    imports = [
      self.homeModules.default
      self.homeModules.desktop
      self.homeModules.development
    ];

    home.username = "nico";
    home.homeDirectory = "/home/nico";
    home.stateVersion = "25.11";

    xdg.configFile."kxkbrc" = {
      force = true;
      text = ''
        [Layout]
        DisplayNames=,
        LayoutList=us,es
        Options=grp:alt_shift_toggle
        ResetOldOptions=true
        SwitchMode=Global
        Use=true
        VariantList=,
      '';
    };
  };

  flake.nixosConfigurations.bmo = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      self.nixosModules.default
      self.nixosModules.desktop
      ./hardware-configuration.nix
      (
        { pkgs, ... }:
        {
          networking.hostName = "bmo";

          services.displayManager.defaultSession = "niri";

          users.users.nico = {
            isNormalUser = true;
            description = "Nicolas Fiz";
            shell = pkgs.fish;
            extraGroups = [
              "networkmanager"
              "wheel"
            ];
          };

          home-manager.users.nico.imports = [ self.homeModules.bmo ];

          nixpkgs.config.allowUnfree = true;
          system.stateVersion = "25.11";
        }
      )
    ];
  };
}
