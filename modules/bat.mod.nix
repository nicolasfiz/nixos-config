{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.bat;
  flake.homeModules.bat =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.bat ];
    };
}
