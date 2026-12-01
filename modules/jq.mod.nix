{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.jq;
  flake.homeModules.jq =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.jq ];
    };
}
