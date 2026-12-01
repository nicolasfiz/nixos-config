{ self, ... }:
{
  flake.homeModules.desktop = self.homeModules.obsidian;
  flake.homeModules.obsidian =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.obsidian ];
    };
}
