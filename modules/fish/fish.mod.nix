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

        shellAliases.repo = "open-repository";

        interactiveShellInit = /* fish */ ''
          set --global fish_greeting
        '';
      };

      xdg.configFile."fish/functions/open-repository.fish".source = ./functions/open-repository.fish;
    };

  perSystem = { lib, pkgs, ... }: {
    checks.open-repository = pkgs.runCommand "check-open-repository" { } /* bash */ ''
      ${lib.getExe pkgs.fish} --no-config --no-execute ${./functions/open-repository.fish}
      touch "$out"
    '';
  };
}
