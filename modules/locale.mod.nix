{ self, ... }:
{
  flake.nixosModules.default = self.nixosModules.locale;
  flake.nixosModules.locale = { lib, ... }: {
    time.timeZone = "Europe/Madrid";

    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = lib.genAttrs [
      "LC_ADDRESS"
      "LC_IDENTIFICATION"
      "LC_MEASUREMENT"
      "LC_MONETARY"
      "LC_NAME"
      "LC_NUMERIC"
      "LC_PAPER"
      "LC_TELEPHONE"
      "LC_TIME"
    ] (_: "es_ES.UTF-8");

    services.xserver.xkb.layout = "us";
  };
}
