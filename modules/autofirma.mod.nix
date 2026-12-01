{ inputs, self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.autofirma;
  flake.nixosModules.autofirma =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ inputs.autofirma-nix.nixosModules.autofirma ];

      programs.autofirma = {
        enable = true;
        firefoxIntegration.enable = true;
        package =
          let
            upstream = inputs.autofirma-nix.packages.${pkgs.stdenv.hostPlatform.system}.autofirma;
          in
          upstream.override {
            # AutoFirma 1.9 predates Firefox's XDG profile location.
            jre = pkgs.writeShellScriptBin "java" /* bash */ ''
              export AFIRMA_NSS_PROFILES_INI="''${XDG_CONFIG_HOME:-$HOME/.config}/mozilla/firefox/profiles.ini"
              exec ${lib.getExe' pkgs.jre "java"} \
                -Des.gob.afirma.keystores.mozilla.UseEnvironmentVariables=true "$@"
            '';
          };
      };

      # The generated key serves the local browser connection, not personal signatures.
      systemd.services.create-autofirma-cert.serviceConfig.ExecStartPost = [
        "${lib.getExe' pkgs.coreutils "chgrp"} users /etc/Autofirma/autofirma.pfx"
        "${lib.getExe' pkgs.coreutils "chmod"} 0640 /etc/Autofirma/autofirma.pfx"
      ];

      # Use the FHS launcher so Firefox invocations can load the NSS libraries.
      programs.firefox.autoConfig = ''
        pref("network.protocol-handler.app.afirma", "${lib.getExe config.programs.autofirma.finalPackage}");
      '';
    };

  flake.homeModules.desktop = self.homeModules.autofirma;
  flake.homeModules.autofirma = {
    xdg.mimeApps = {
      enable = true;
      defaultApplications."x-scheme-handler/afirma" = "Autofirma.desktop";
    };
  };
}
