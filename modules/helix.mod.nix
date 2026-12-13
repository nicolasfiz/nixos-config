{ self, ... }:
{
  flake.homeModules.development = self.homeModules.helix;
  flake.homeModules.helix = { lib, pkgs, ... }: {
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

          # Show completions after one character and a 50 ms pause.
          completion-trigger-len = 1;
          completion-timeout = 50;

          # Show hints at line ends and more detail for warnings and errors under the cursor.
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
            formatter.command = lib.getExe pkgs.nixfmt;
            auto-format = true;
          }
        ];
      };

      extraPackages = with pkgs; [
        # Fish
        fish-lsp

        # Nix
        nil
      ];
    };

    home.sessionVariables = {
      SUDO_EDITOR = "hx";
    };
  };
}
