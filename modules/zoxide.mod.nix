{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.zoxide;
  flake.homeModules.zoxide = {
    programs.zoxide = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
    };
  };
}
