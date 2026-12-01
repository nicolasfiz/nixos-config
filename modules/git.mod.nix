{ self, ... }:
{
  flake.homeModules.development = self.homeModules.git;
  flake.homeModules.git = {
    programs.git = {
      enable = true;
      settings = {
        user.name = "nicolasfiz";
        user.email = "48472860+nicolasfiz@users.noreply.github.com";
        url."git@github.com:".insteadOf = "https://github.com/";
      };
    };
  };
}
