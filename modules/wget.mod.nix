{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.wget;
  flake.homeModules.wget =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.wget ];
    };
}
