{ self, ... }:
{
  flake.homeModules.development = self.homeModules.go;
  flake.homeModules.go =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.go ];
    };
}
