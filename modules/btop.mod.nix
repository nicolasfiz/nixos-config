{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.btop;
  flake.homeModules.btop =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.btop ];
    };
}
