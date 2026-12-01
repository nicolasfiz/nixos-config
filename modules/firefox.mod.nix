{ self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.firefox;
  flake.nixosModules.firefox = {
    programs.firefox.enable = true;
  };
}
