{ self, ... }:
{
  flake.homeModules.development = self.homeModules.python;
  flake.homeModules.python =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.python3 ];
    };
}
