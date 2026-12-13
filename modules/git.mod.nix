{ self, ... }:
{
  flake.homeModules.development = self.homeModules.git;
  flake.homeModules.git =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      home.packages = [
        pkgs.hunk
        pkgs.difftastic
      ];

      xdg.configFile."hunk/config.toml".text = ''
        mode = "split"
        theme = "gruvbox-dark-hard"
      '';

      programs.git = {
        enable = true;

        signing = {
          format = "ssh";
          key = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
          signByDefault = true;
        };

        settings = {
          url."git@github.com:".insteadOf = "https://github.com/";

          alias.ddiff = "-c diff.external=${lib.getExe pkgs.difftastic} diff";
          commit.verbose = true;
        };
      };
    };
}
