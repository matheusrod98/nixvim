# Nixvim

## Git hooks

From the repository root, enter the dev shell with a persistent Nix profile:

```sh
nix develop --profile "$(git rev-parse --absolute-git-dir)/nixvim-dev"
```

The dev shell installs the Git hooks and generates `.pre-commit-config.yaml`.
The profile keeps the hook runner and its dependencies alive through Nix
garbage collection, so commits also work after you exit the shell. Use the same
command after pulling changes to the flake.

To repair an existing stale hook, remove the generated symlink with
`unlink .pre-commit-config.yaml` and rerun the command above.
