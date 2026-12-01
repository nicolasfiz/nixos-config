{ self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.plasma;
  flake.nixosModules.plasma = {
    services.xserver.enable = false;

    services.displayManager.sddm.enable = true;
    services.desktopManager.plasma6.enable = true;

    services.printing.enable = false;
  };
}
