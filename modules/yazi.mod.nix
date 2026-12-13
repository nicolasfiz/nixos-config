{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.yazi;
  flake.homeModules.yazi =
    { lib, pkgs, ... }:
    {
      home.packages = [ pkgs.yazi ];
      programs.fish.shellAliases.y = lib.getExe pkgs.yazi;
    };
}
