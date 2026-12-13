# NixOS configurations

I use this flake to share NixOS and Home Manager features across machines.
Each [host](hosts/) selects its own hardware configuration, bootloader,
desktop sessions and user environment.

## How the flake fits together

Inspired by RGBCube’s [ncc](https://github.com/RGBCube/ncc), this flake
organizes configuration by feature. A single file can configure the system,
set user preferences and export a package or a check.

[flake.nix](flake.nix) recursively imports every `*.mod.nix` file into
flake-parts. Each feature defines a named module and contributes it to one
or more groups. Hosts select groups independently for each layer.

| Layer | Available groups | Examples |
| --- | --- | --- |
| NixOS | `default`, `desktop` | NetworkManager, PipeWire, display sessions |
| Home Manager | `default` (includes `shell`), `desktop`, `development` | Fish aliases, Ghostty settings, Git, editors |

For a small example, follow [eza](modules/eza.mod.nix). It installs the
package and defines the Fish alias `e`. Its contribution to `shell` reaches
the user through [Home Manager’s default group](modules/home-manager.mod.nix).
Removing that contribution removes both the package and its alias from the group.

[Niri](modules/niri/niri.mod.nix) shows how the layers work together.
NixOS owns the session and portals. Home Manager installs the
[keybindings and layout](modules/niri/config.kdl). The flake also exposes
a Niri command that uses the same file, so you can validate it independently.

## Verify without activating

With Nix and flakes enabled, run these from the repository root.

```sh
nix flake check
nix run .#niri -- validate
nix eval --json .#nixosConfigurations --apply builtins.attrNames
```

To build the current machine, use its hostname. To build for another machine,
replace `$(hostname)` with a name from the list above.

```sh
nix build ".#nixosConfigurations.$(hostname).config.system.build.toplevel" --no-link
```

The checks validate the packaged Niri configuration and parse the Fish
repository helper. The full build also builds the Home Manager generation.
Niri may warn about missing optional DMS fragments.
Those files are created during a desktop session.

## Adding a host

1. Create `hosts/<hostname>/<hostname>.mod.nix` and place that machine’s
   generated `hardware-configuration.nix` beside it.
2. Define `flake.nixosConfigurations.<hostname>` with
   `inputs.nixpkgs.lib.nixosSystem`. Import the hardware file and the groups
   you need. Set `networking.hostName` to match the output name.
3. Choose a bootloader. Import `self.nixosModules.boot` for systemd-boot
   with writable EFI variables, or configure the machine’s own bootloader.
4. Define the user accounts, Home Manager imports and state versions for the
   machine. Keep shared features in [modules](modules/).
5. Track the new files with Git, then run the checks and build the new host.

The flake currently exports packages and checks for `x86_64-linux`.
For a new architecture, review package support before extending `systems`
in [flake.nix](flake.nix).

## Desktop preferences

Edit [the DMS module](modules/dms-shell/dms-shell.mod.nix) to change the theme,
bar, dock or other desktop preferences. Home Manager generates
`$XDG_CONFIG_HOME/dms/settings.json` and replaces any existing file at that path
on activation. Save a copy first if you have local preferences you want to keep.
Changes made through the DMS interface may only last for the current session.

See [AGENTS.md](AGENTS.md) for the module template, formatting conventions
and host activation commands.
