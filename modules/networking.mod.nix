{ self, ... }:
{
  flake.nixosModules.default = self.nixosModules.networking;
  flake.nixosModules.networking =
    { ... }:
    {
      networking.networkmanager.enable = true;
    };
}
