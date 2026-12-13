# Repository Guidelines

## Project Structure & Module Organization

This NixOS flake uses dendritic architecture with flake-parts and Home Manager.

- `flake.nix` declares inputs and discovers `*.mod.nix` files recursively; `flake.lock` pins dependencies.
- `hosts/<hostname>/` assembles the system and user configuration, including generated hardware settings.
- `modules/` contains reusable features and companion assets, such as `niri/config.kdl` and `fish/functions/open-repository.fish`.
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

Run from the repository root. Replace `<hostname>` with a name from `nix eval --json .#nixosConfigurations --apply builtins.attrNames`.

- `nix flake check`: validate outputs.
- `nix build ".#nixosConfigurations.<hostname>.config.system.build.toplevel" --no-link`: build without activation.
- `sudo nixos-rebuild test --flake ".#<hostname>"`: temporarily activate on the intended host.
- `sudo nixos-rebuild switch --flake ".#<hostname>"`: activate and update the boot default.
- `nix fmt -- modules/example.mod.nix`: format Nix code with the pinned nixfmt.

Track new files with `git add <path>` before flake evaluation. Prefer modern `nix` commands over legacy equivalents. For dependency inspection, run `nix flake archive --json` separately, then inspect specific returned paths; avoid searching all of `/nix/store`. Use `jq` for JSON.

## Coding Style & Naming Conventions

Use two-space indentation and `nixfmt`; run `nixfmt` on every Nix file you modify. Helix also configures `nil`. Match feature filenames and exported names. Separate unrelated options with blank lines.

Reference configurable values through `config.*`; reserve `let` for helpers and computations. Prefer `lib.getExe` for executable paths in generated scripts and aliases. Annotate embedded code with language comments, such as `/* bash */`. Keep host overrides in `hosts/<hostname>/`.

## Testing Guidelines

Run `nix flake check` and a system build. The checks cover Niri configuration and Fish syntax. Define new checks alongside the feature under `perSystem.checks`. Verify affected behavior after temporary activation when appropriate.

## Commit Guidelines

Use `scope: imperative summary` when writing or suggesting commit messages.

- Use the feature name for module changes and the hostname for host-specific changes.
- Use `flake` for flake infrastructure, inputs and lockfile updates.
- Use `treewide` for repository-wide changes.
- Use `docs` for documentation and `agents` for agent instructions.
- Start the summary with a lowercase imperative verb and omit the trailing period.
- Aim for a subject line under 72 characters, including the scope.
- Name the behavior that changes or the inputs being updated.
- Keep each commit focused on one logical change.
- Explain non-obvious decisions in the commit body.

```text
direnv: enable nix-direnv with Fish integration
ghostty: bind Ctrl+Shift+H to paste scrollback
git: add diff tools and enable verbose commits
nix: install dix
flake: update nixpkgs and Home Manager
treewide: format Nix modules with nixfmt
docs: explain how to add a host
agents: document commit conventions
```

## Configuration Safety

Install software on this NixOS system only through declarative configuration. Never recommend or perform imperative installations.

Exclude credentials. Review lockfile updates deliberately. Preserve generated hardware settings and avoid routine state-version changes.
