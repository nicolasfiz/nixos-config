{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.direnv;
  flake.homeModules.direnv = {
    programs.direnv = {
      enable = true;
      enableFishIntegration = true;
      nix-direnv.enable = true;
    };
  };
}
