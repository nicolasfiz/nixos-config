{ self, ... }:
{
  flake.homeModules.development = self.homeModules.jujutsu;
  flake.homeModules.jujutsu =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.jujutsu ];
    };
}
