{ self, ... }:
{
  flake.homeModules.desktop = self.homeModules.zed;
  flake.homeModules.zed =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      home.packages = [ pkgs.nil ];
      programs.fish.shellAliases.zed = lib.getExe config.programs.zed-editor.package;

      programs.zed-editor = {
        enable = true;
        installRemoteServer = false;

        userSettings = {
          helix_mode = true;

          # Match Helix's Gruvbox colors for Nix attributes and parameters.
          theme_overrides =
            let
              gruvbox = color: {
                syntax = {
                  "variable.member".color = color;
                  "variable.parameter" = {
                    inherit color;
                    font_style = "italic";
                  };
                };
              };
            in
            {
              "Gruvbox Dark" = gruvbox "#83a598";
              "Gruvbox Light" = gruvbox "#076678";
            };

          command_aliases = {
            bc = "tabclose";
            bco = "tabonly";
            reopen = "pane::ReopenClosedItem";
            yank-path = "workspace::CopyRelativePath";
          };
        };

        userKeymaps = [
          {
            context = "Editor && (vim_mode == helix_normal || vim_mode == helix_select) && !menu";
            bindings = {
              "space u" = "pane::ReopenClosedItem";
              "space shift-d" = "diagnostics::Deploy";
              "space shift-y" = "workspace::CopyRelativePath";
            };
          }
        ];
      };
    };
}
