{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.ripgrep;
  flake.homeModules.ripgrep =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.ripgrep ];
    };
}
