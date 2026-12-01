{ self, ... }:
{
  flake.homeModules.development = self.homeModules.nodejs;
  flake.homeModules.nodejs =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.nodejs ];
    };
}
