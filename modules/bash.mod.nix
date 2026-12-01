{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.bash;
  flake.homeModules.bash = {
    programs.bash.enable = true;
  };
}
