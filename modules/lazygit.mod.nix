{ self, ... }:
{
  flake.homeModules.development = self.homeModules.lazygit;
  flake.homeModules.lazygit =
    { lib, pkgs, ... }:
    {
      home.packages = [ pkgs.lazygit ];
      programs.fish.shellAliases.lzg = lib.getExe pkgs.lazygit;
    };
}
