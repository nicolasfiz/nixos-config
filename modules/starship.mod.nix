{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.starship;
  flake.homeModules.starship = {
    programs.starship = {
      enable = true;
      enableFishIntegration = true;
    };
  };
}
