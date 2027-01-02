# nixpkg-canopy

Nix packaging for the Rust `canopy` CLI.

## Package

- Upstream: [RogerNavelsaker/canopy](https://github.com/RogerNavelsaker/canopy)
- Pinned commit: `00a9a99541c2c93e45c77dc5568a01ac4101e26d`
- Installed binary: `canopy`

`Cargo.lock` pins the Rust dependencies, including the `rhizome` git dependency. Nix vendors those dependencies during evaluation and builds the package offline in the sandbox. Shell completions for Bash, Zsh, and Fish are installed with the package.
