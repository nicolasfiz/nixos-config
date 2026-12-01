{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.curl;
  flake.homeModules.curl =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.curl ];
    };
}
