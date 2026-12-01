{ self, ... }:
{
  flake.homeModules.development = self.homeModules.helix;
  flake.homeModules.helix = { pkgs, ... }: {
    home.packages = [ pkgs.nixfmt ];

    programs.helix = {
      enable = true;
      defaultEditor = true;
      settings = {
        theme = "gruvbox";
        editor = {
          line-number = "relative";
          cursorline = true;
          bufferline = "multiple";
          popup-border = "all";

          # Autocomplete a bit faster
          completion-trigger-len = 1;
          completion-timeout = 50;

          # Useful diagnostics
          end-of-line-diagnostics = "hint";

          lsp = {
            display-inlay-hints = true;
          };

          inline-diagnostics = {
            cursor-line = "warning";
          };

          cursor-shape = {
            normal = "block";
            insert = "bar";
            select = "underline";
          };

        };
      };

      languages = {
        language = [
          {
            name = "nix";
            language-servers = [ "nil" ];
            formatter.command = "nixfmt";
            auto-format = true;
          }
        ];
      };

      extraPackages = with pkgs; [
        # Fish
        fish-lsp

        # Nix
        nil
        nixfmt
      ];
    };

    home.sessionVariables = {
      SUDO_EDITOR = "hx";
    };
  };
}
