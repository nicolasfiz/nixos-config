{ self, ... }:
{
  flake.nixosModules.default = self.nixosModules.nix;
  flake.nixosModules.nix =
    { pkgs, ... }:
    {
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      environment.systemPackages = [ pkgs.dix ];
    };
}
