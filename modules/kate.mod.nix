{ self, ... }:
{
  flake.homeModules.desktop = self.homeModules.kate;
  flake.homeModules.kate =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.kdePackages.kate ];
    };
}
