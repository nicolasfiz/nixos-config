{ inputs, self, ... }:
{
  flake.homeModules.development = self.homeModules.codex;
  flake.homeModules.codex =
    { pkgs, ... }:
    {
      imports = [ self.homeModules.ripgrep ];

      home.packages = [ inputs.codex-cli-nix.packages.${pkgs.stdenv.hostPlatform.system}.codex ];

      home.file.".codex/AGENTS.md".text = ''
        # Working preferences

        Use ripgrep (`rg`) instead of `grep` to search file contents. Use
        `rg --files` to discover files. Only fall back to other tools when
        ripgrep is unavailable or cannot perform the required search.

        Proceed with routine file reads, searches, Git inspection, and Nix
        queries without asking for confirmation. Use the configured command
        allow rules when sandbox restrictions require escalation.

        Prefer modern `nix` commands for Nix inspection. Run `nix flake archive
        --json` separately to locate pinned dependencies, then inspect specific
        returned paths. Do not search all of `/nix/store`.
      '';

      # Keep interactive approvals in the separate, writable default.rules file.
      home.file.".codex/rules/read-only.rules".text = ''
        # Routine file inspection and search.
        prefix_rule(
            pattern = [["rg", "ls", "cat", "head", "tail", "wc", "file", "stat", "readlink", "pwd"]],
            decision = "allow",
        )

        # Git commands that inspect the working tree and history.
        prefix_rule(
            pattern = ["git", ["status", "diff", "log", "show", "ls-files", "ls-tree", "rev-parse"]],
            decision = "allow",
        )

        # Nix evaluation and dependency inspection; activation is separate.
        prefix_rule(
            pattern = ["nix", ["eval", "path-info"]],
            decision = "allow",
        )
        prefix_rule(
            pattern = ["nix", "flake", ["metadata", "show", "archive"]],
            decision = "allow",
        )
        prefix_rule(
            pattern = ["nix", "derivation", "show"],
            decision = "allow",
        )
      '';
    };
}
