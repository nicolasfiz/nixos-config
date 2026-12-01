{ self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.fonts;
  flake.nixosModules.fonts =
    { config, pkgs, ... }:
    {
      fonts.packages = with pkgs; [
        lexend
        nerd-fonts.jetbrains-mono

        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-lgc-plus
        noto-fonts-color-emoji
      ];

      fonts.fontconfig.defaultFonts = {
        serif = config.fonts.fontconfig.defaultFonts.sansSerif;
        sansSerif = [ "Lexend" ];
        monospace = [ "JetBrainsMono Nerd Font" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
}
