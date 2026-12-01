{ self, ... }:
{
  flake.homeModules.desktop = self.homeModules.zed;
  flake.homeModules.zed =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.nil ];

      programs.zed-editor = {
        enable = true;
        installRemoteServer = false;

        userSettings = {
          helix_mode = true;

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
