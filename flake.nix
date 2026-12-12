{
  description = "bmo nixos system configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helium-browser.url = "github:oxcl/nix-flake-helium-browser";
    codex-cli-nix = {
      url = "github:sadjow/codex-cli-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    t3code-nix = {
      url = "github:boltflake/t3code-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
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
