{ self, ... }:
{
  flake.homeModules.development = self.homeModules.claude-code;
  flake.homeModules.claude-code =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.claude-code ];
    };
}
