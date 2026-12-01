{ self, ... }:
{
  flake.homeModules.desktop = self.homeModules.ghostty;
  flake.homeModules.ghostty =
    { osConfig, ... }:
    {
      programs.ghostty = {
        enable = true;
        settings = {
          theme = "Gruvbox Dark";
          shell-integration = "fish";
          font-family = builtins.head osConfig.fonts.fontconfig.defaultFonts.monospace;
          mouse-hide-while-typing = true;
          mouse-scroll-multiplier = "discrete:1";
          window-decoration = "false";

          keybind = [ "ctrl+shift+h=write_scrollback_file:paste" ];
        };
      };
    };
}
