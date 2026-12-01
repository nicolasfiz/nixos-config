{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.glow;
  flake.homeModules.glow =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.glow ];
    };
}
