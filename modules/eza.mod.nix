{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.eza;
  flake.homeModules.eza =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.eza ];
    };
}
