{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.fzf;
  flake.homeModules.fzf =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.fzf ];
    };
}
