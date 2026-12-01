{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.zellij;

  flake.homeModules.zellij =
    { ... }:
    let
      primaryModes = [
        {
          mode = "pane";
          key = "p";
        }
        {
          mode = "resize";
          key = "n";
        }
        {
          mode = "scroll";
          key = "s";
        }
        {
          mode = "session";
          key = "o";
        }
        {
          mode = "tab";
          key = "t";
        }
        {
          mode = "move";
          key = "m";
        }
      ];
      primaryModeKeybinds =
        { mode, key }:
        let
          keys = [ "Alt ${key}" ];
        in
        [
          # Pressing the same shortcut while already in the mode
          # returns to normal mode.
          {
            ${mode}._children = [
              {
                bind = {
                  _args = keys;
                  _children = [
                    { SwitchToMode._args = [ "normal" ]; }
                  ];
                };
              }
            ];
          }

          # Enter the mode from everywhere except locked
          # and the mode itself.
          {
            shared_except = {
              _args = [
                mode
                "locked"
              ];

              _children = [
                {
                  bind = {
                    _args = keys;
                    _children = [
                      { SwitchToMode._args = [ mode ]; }
                    ];
                  };
                }
              ];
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
              # Remove the default primary Ctrl bindings.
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

            # Ctrl+a acts as an escape hatch:
            # lock Zellij and let the application receive everything.
            {
              shared_except = {
                _args = [ "locked" ];

                _children = [
                  {
                    bind = {
                      _args = [ "Ctrl a" ];
                      _children = [
                        { SwitchToMode._args = [ "locked" ]; }
                      ];
                    };
                  }
                ];
              };
            }

            # Ctrl+a again unlocks Zellij.
            {
              locked._children = [
                {
                  bind = {
                    _args = [ "Ctrl a" ];
                    _children = [
                      { SwitchToMode._args = [ "normal" ]; }
                    ];
                  };
                }
              ];
            }
          ]
          ++ builtins.concatMap primaryModeKeybinds primaryModes;
        };
      };

      xdg.configFile."zellij/config.kdl".force = true;
    };
}
