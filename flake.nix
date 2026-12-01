{
  description = "nico nixos system configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    autofirma-nix = {
      url = "github:nix-community/autofirma-nix";
      inputs.home-manager.follows = "home-manager";
      inputs.flake-parts.follows = "flake-parts";
    };
    helium-browser.url = "github:oxcl/nix-flake-helium-browser";
  };

  outputs =
    inputs@{ flake-parts, nixpkgs, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.home-manager.flakeModules.home-manager
      ]
      ++ (
        let
          inherit (nixpkgs.lib) hasSuffix;
          inherit (nixpkgs.lib.filesystem) listFilesRecursive;
        in
        builtins.filter (path: hasSuffix ".mod.nix" (toString path)) (listFilesRecursive ./.)
      );

      systems = [ "x86_64-linux" ];
    };
}
