{ self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.keyd;
  flake.nixosModules.keyd = {
    services.keyd = {
      enable = true;
      keyboards.default = {
        ids = [ "*" ];
        settings.main = {
          capslock = "esc";
          esc = "capslock";
        };
      };
    };
  };
}
