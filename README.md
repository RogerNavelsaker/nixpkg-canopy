# nixpkg-canopy

Nix packaging for the Rust `canopy` CLI.

## Package

- Upstream: [RogerNavelsaker/canopy](https://github.com/RogerNavelsaker/canopy)
- Pinned commit: `0913cb150068d5f5de2a8cc3fc593031c5b530a9`
- Installed binary: `canopy`

`Cargo.lock` pins the Rust dependencies, including the `rhizome` git dependency. Nix vendors those dependencies during evaluation and builds the package offline in the sandbox. Shell completions for Bash, Zsh, and Fish are installed with the package.
