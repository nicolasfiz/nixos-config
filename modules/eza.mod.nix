{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.eza;
  flake.homeModules.eza =
    { lib, pkgs, ... }:
    {
      home.packages = [ pkgs.eza ];
      programs.fish.shellAliases.e = lib.getExe pkgs.eza;
    };
}
