{ self, ... }:
{
  flake.homeModules.development = self.homeModules.git;
  flake.homeModules.git =
    { lib, pkgs, ... }:
    {
      home.packages = [
        pkgs.hunk
        pkgs.difftastic
      ];

      xdg.configFile."hunk/config.toml".text = ''
        mode = "split"
      '';

      programs.git = {
        enable = true;
        settings = {
          user.name = "nicolasfiz";
          user.email = "48472860+nicolasfiz@users.noreply.github.com";
          url."git@github.com:".insteadOf = "https://github.com/";

          alias.ddiff = "-c diff.external=${lib.getExe pkgs.difftastic} diff";
          commit.verbose = true;
        };
      };
    };
}
