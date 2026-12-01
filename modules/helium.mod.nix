{ inputs, self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.helium;
  flake.nixosModules.helium = {
    imports = [ inputs.helium-browser.nixosModules.default ];

    programs.helium = {
      enable = true;
      policies = {
        DefaultSearchProviderEnabled = true;
        DefaultSearchProviderKeyword = "brave";
        DefaultSearchProviderName = "Brave Search";
        DefaultSearchProviderSearchURL = "https://search.brave.com/search?q={searchTerms}";

        # Continue where you left off.
        RestoreOnStartup = 1;
      };
    };
  };

  flake.homeModules.desktop = self.homeModules.helium;
  flake.homeModules.helium =
    { lib, pkgs, ... }:
    {
      # certutil and pk12util manage Helium's personal certificates in its NSS database.
      home.packages = [ pkgs.nssTools ];

      xdg.mimeApps = {
        enable = true;
        defaultApplications = lib.genAttrs [
          "application/xhtml+xml"
          "text/html"
          "x-scheme-handler/http"
          "x-scheme-handler/https"
        ] (_: "helium.desktop");
      };
    };
}
