{ self, ... }:
{
  flake.nixosModules.desktop = self.nixosModules.partition-manager;
  flake.nixosModules.partition-manager =
    { pkgs, ... }:
    {
      programs.partition-manager.enable = true;
      environment.systemPackages = [ pkgs.exfatprogs ];
    };
}
