{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.unzip;
  flake.homeModules.unzip =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.unzip ];
    };
}
