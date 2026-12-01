{ self, ... }:
{
  flake.homeModules.development = self.homeModules.git;
  flake.homeModules.git = {
    programs.git = {
      enable = true;
      settings = {
        user.name = "nicolasfiz";
        user.email = "nicolasfiz@outlook.com";
        url."git@github.com:".insteadOf = "https://github.com/";
      };
    };
  };
}
