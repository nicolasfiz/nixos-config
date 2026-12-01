{ self, ... }:
{
  flake.homeModules.development = self.homeModules.t3code;
  flake.homeModules.t3code =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.t3code ];
    };
}
