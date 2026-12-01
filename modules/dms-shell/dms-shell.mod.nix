{ self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.dms-shell;
  flake.nixosModules.dms-shell = {
    programs.dux-shell = {
      enable = true;
      # Start with Niri rather than every graphical session (including Plasma).
      systemd.target = "niri.service";
    };

    services.upower.enable = true;
  };

  flake.homeModules.desktop = self.homeModules.dms-shell;
  flake.homeModules.dms-shell =
    {
      config,
      lib,
      osConfig,
      pkgs,
      ...
    }:
    {
      xdg.configFile."DankMaterialShell/themes/declarative-gruvbox-multi.json".source =
        ./gruvbox-multi.json;

      xdg.configFile."DankMaterialShell/theme-settings.json".text = builtins.toJSON {
        fontFamily = builtins.head osConfig.fonts.fontconfig.defaultFonts.sansSerif;
        monoFontFamily = builtins.head osConfig.fonts.fontconfig.defaultFonts.monospace;
        displayFontFamily = builtins.head osConfig.fonts.fontconfig.defaultFonts.sansSerif;
        currentThemeName = "custom";
        currentThemeCategory = "registry";
        customThemeFile = "${config.xdg.configHome}/DankMaterialShell/themes/declarative-gruvbox-multi.json";
        registryThemeVariants.gruvboxMulti.dark = {
          flavor = "classic-hard-dark";
          accent = "green";
        };
      };

      # Keep the bar and other settings writable through the DMS UI.
      home.activation.dmsTheme = lib.hm.dag.entryAfter [ "linkGeneration" ] /* bash */ ''
        dms_settings=${lib.escapeShellArg "${config.xdg.configHome}/DankMaterialShell/settings.json"}
        dms_theme=${
          lib.escapeShellArg (toString config.xdg.configFile."DankMaterialShell/theme-settings.json".source)
        }
        if [ -f "$dms_settings" ]; then
          dms_existing="$dms_settings"
        else
          dms_existing=${pkgs.writeText "dms-empty-settings.json" "{}"}
        fi

        dms_merged=$(${lib.getExe pkgs.jq} -s '
          def is_layout:
            . == "keyboard_layout_name" or
            (type == "object" and (.id == "keyboard_layout_name" or .widgetId == "keyboard_layout_name"));
          (.[0] * .[1]) |
          .barConfigs //= [{
            id: "default", name: "Main Bar", enabled: true, position: 0,
            screenPreferences: ["all"], showOnLastDisplay: true,
            leftWidgets: ["launcherButton", "workspaceSwitcher", "focusedWindow"],
            centerWidgets: ["music", "clock", "weather"],
            rightWidgets: ["systemTray", "clipboard", "cpuUsage", "memUsage", "notificationButton", "battery", "controlCenterButton"]
          }] |
          .barConfigs |= map(
            if .id == "default" then
              ([.leftWidgets[]?, .centerWidgets[]?, .rightWidgets[]?] | map(select(is_layout)) | first // "keyboard_layout_name") as $layout |
              .leftWidgets |= map(select(is_layout | not)) |
              .centerWidgets |= map(select(is_layout | not)) |
              .rightWidgets |= (map(select(is_layout | not)) as $widgets |
                ($widgets | map(. == "clipboard" or (type == "object" and (.id == "clipboard" or .widgetId == "clipboard"))) | index(true)) as $index |
                ($index // ($widgets | length)) as $position |
                $widgets[:$position] + [$layout] + $widgets[$position:])
            else . end
          )
        ' "$dms_existing" "$dms_theme")
        if ! ${pkgs.diffutils}/bin/cmp -s "$dms_settings" <(printf '%s\n' "$dms_merged"); then
          run ${pkgs.coreutils}/bin/mkdir -p "$(${pkgs.coreutils}/bin/dirname "$dms_settings")"
          if [ "''${DRY_RUN:-0}" != 1 ]; then
            dms_temp=$(${pkgs.coreutils}/bin/mktemp "$dms_settings.XXXXXX")
            printf '%s\n' "$dms_merged" > "$dms_temp"
            ${pkgs.coreutils}/bin/mv "$dms_temp" "$dms_settings"
          fi
        fi
      '';
    };
}
