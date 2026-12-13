{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.zellij;
  flake.homeModules.zellij =
    let
      switchMode = key: mode: {
        bind = {
          _args = [ key ];
          _children = [ { SwitchToMode._args = [ mode ]; } ];
        };
      };

      # Press the shortcut again to return to normal. Locked mode passes Alt keys through.
      toggleMode = mode: key: [
        { ${mode}._children = [ (switchMode key "normal") ]; }
        {
          shared_except = {
            _args = [
              mode
              "locked"
            ];
            _children = [ (switchMode key mode) ];
          };
        }
      ];
    in
    {
      programs.zellij = {
        enable = true;
        settings = {
          theme = "gruvbox-dark";
          default_mode = "normal";

          keybinds._children = [
            {
              unbind._args = [
                "Ctrl g"
                "Ctrl h"
                "Ctrl n"
                "Ctrl o"
                "Ctrl p"
                "Ctrl s"
                "Ctrl t"
              ];
            }
            {
              shared_except = {
                _args = [ "locked" ];
                _children = [ (switchMode "Ctrl a" "locked") ];
              };
            }
            { locked._children = [ (switchMode "Ctrl a" "normal") ]; }
          ]
          ++ toggleMode "pane" "Alt p"
          ++ toggleMode "resize" "Alt n"
          ++ toggleMode "scroll" "Alt s"
          ++ toggleMode "session" "Alt o"
          ++ toggleMode "tab" "Alt t"
          ++ toggleMode "move" "Alt m";
        };
      };

      xdg.configFile."zellij/config.kdl".force = true;
    };
}
