{ inputs, self, ... }:
{
  flake.nixosModules.default = self.nixosModules.home-manager;
  flake.nixosModules.home-manager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
    };
  };

  flake.homeModules.default = self.homeModules.shell;
}
