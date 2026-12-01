{ self, ... }:
{
  flake.homeModules.desktop = self.homeModules.zed;
  flake.homeModules.zed =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        zed-editor
        nil
      ];
    };
}
