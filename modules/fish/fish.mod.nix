{ self, ... }:
{
  flake.nixosModules.default = self.nixosModules.fish;
  flake.nixosModules.fish = {
    programs.fish.enable = true;
  };

  flake.homeModules.shell = self.homeModules.fish;
  flake.homeModules.fish =
    { pkgs, ... }:
    {
      programs.fish = {
        enable = true;

        plugins = [
          {
            name = "autopair";
            src = pkgs.fishPlugins.autopair.src;
          }
          {
            name = "fzf-fish";
            src = pkgs.fishPlugins.fzf-fish.src;
          }
        ];

        shellAliases = {
          lzg = "lazygit";
          y = "yazi";
          repo = "open-repository";
          zed = "zeditor";
          e = "eza";
        };

        interactiveShellInit = ''
          set --global fish_greeting
        '';
      };

      xdg.configFile."fish/functions/open-repository.fish".source = ./functions/open-repository.fish;
    };
}
