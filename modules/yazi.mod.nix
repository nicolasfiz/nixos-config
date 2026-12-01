{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.yazi;
  flake.homeModules.yazi =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.yazi ];
    };
}
