{ self, ... }:
{
  flake.homeModules.development = self.homeModules.c;
  flake.homeModules.c =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        gcc
        gnumake
        cmake
        pkg-config
      ];
    };
}
