# Repository Guidelines

## Project Structure & Module Organization

This `x86_64-linux` NixOS configuration uses dendritic architecture with flake-parts and Home Manager.

- `flake.nix` declares inputs and discovers `*.mod.nix` files recursively; `flake.lock` pins dependencies.
- `hosts/bmo/` assembles the system and user configuration, including generated hardware settings.
- `modules/` contains reusable features and companion assets, such as `niri/config.kdl` and `fish/functions/open-repo.fish`.
- Use a local `TODOS.md` to track pending work.

## Dendritic Architecture & Creating Modules

Organize by feature. Each discovered file is a flake-parts module that can expose NixOS settings, Home Manager settings, and packages together. Outer arguments include `self` and `inputs`; nested configuration modules receive `pkgs`, `lib`, and `config`.

Create `modules/<feature>.mod.nix`, or `modules/<feature>/<feature>.mod.nix` alongside companion files. No manual import in `flake.nix` is needed. A shell feature follows this pattern:

```nix
{ self, ... }:
{
  flake.homeModules.shell = self.homeModules.example;
  flake.homeModules.example = { pkgs, ... }: {
    home.packages = [ pkgs.example ];
  };
}
```

Replace `example` with the feature/package name. Use `flake.nixosModules` for system configuration and `flake.homeModules` for user configuration. Contributions to groups such as `default`, `desktop`, `shell`, and `development` merge across files. Hosts import groups and add overrides; discovery alone does not activate features. Export packages through `perSystem`, as demonstrated in `modules/niri/niri.mod.nix`.

## Build, Test, and Development Commands

Run from the repository root:

- `nix flake check`: validate outputs.
- `nix build .#nixosConfigurations.bmo.config.system.build.toplevel`: build without activation.
- `sudo nixos-rebuild test --flake .#bmo`: temporarily activate on the intended host.
- `sudo nixos-rebuild switch --flake .#bmo`: activate and update the boot default.
- `nixfmt modules/example.mod.nix`: format Nix code.

Track new files with `git add <path>` before flake evaluation. Prefer modern `nix` commands over legacy equivalents. For dependency inspection, run `nix flake archive --json` separately, then inspect specific returned paths; avoid searching all of `/nix/store`. Use `jq` for JSON.

## Coding Style & Naming Conventions

Use two-space indentation and `nixfmt`; run `nixfmt` on every Nix file you modify. Helix also configures `nil`. Match feature filenames and exported names. Separate unrelated options with blank lines.

Reference configurable values through `config.*`; reserve `let` for helpers and computations. Prefer `lib.getExe` for executable paths in generated scripts and aliases. Annotate embedded code with language comments, such as `/* bash */`. Keep host overrides in `hosts/bmo/`.

## Testing Guidelines

No test framework, custom flake checks, or coverage target exists. Run flake checks and a system build; verify affected behavior after temporary activation when appropriate.

## Commit & Pull Request Guidelines

Use `scope: imperative summary` when writing or suggesting commit messages.
Choose the module or feature name as the scope, the host name for host-specific
changes, and `flake` for input or lockfile updates. Name the behavior that changes
or the inputs being updated. Keep each commit focused on one logical change.

```text
direnv: enable nix-direnv with Fish integration
ghostty: bind Ctrl+Shift+H to paste scrollback
git: add diff tools and enable verbose commits
nix: install dix
flake: update nixpkgs and Home Manager
```

## Configuration Safety

Install software on this NixOS system only through declarative configuration. Never recommend or perform imperative installations.

Exclude credentials. Review lockfile updates deliberately. Preserve generated hardware settings and avoid routine state-version changes.
