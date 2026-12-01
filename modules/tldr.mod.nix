{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.tldr;
  flake.homeModules.tldr =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.tldr ];
    };
}
