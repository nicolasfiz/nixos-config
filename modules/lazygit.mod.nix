{ self, ... }:
{
  flake.homeModules.development = self.homeModules.lazygit;
  flake.homeModules.lazygit =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.lazygit ];
    };
}
