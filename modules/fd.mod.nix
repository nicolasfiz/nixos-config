{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.fd;
  flake.homeModules.fd =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.fd ];
    };
}
