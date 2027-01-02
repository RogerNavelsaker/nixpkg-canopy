# Canopy Phase 1 packaging contract

Package the verified Canopy source revision with the shared merged Rhizome pin and provide reproducible Nix and channel evidence.

## Ownership and sources
This spec and suite-phase1-rollout share local owner `nixpkg-canopy-d40804`; actionable packaging seed: `nixpkg-canopy-856519`. Pinned global context: [Home PR #27](https://github.com/RogerNavelsaker/home/pull/27), exact planning commit `e7e96af220b406279a1c0c968d5a28e836cbb476`; global spec `suite-phase1`, plan `suite-phase1-rollout`; coordinator epic `main-96eb41`, source consumer `main-2b7200`, shared pin `main-55b710`, packaging closure `main-f33057`. Source handoff: `RogerNavelsaker/canopy`, current draft spec and plan both named `suite-phase1` and `suite-phase1-rollout`; that planning revision is not the eventual verified source SHA. The source draft's package pointer is a cross-repo handoff; nixpkg-canopy owns the actionable packaging seed.

## Acceptance
Execution starts only after the Canopy source revision is verified and the actual merged 40-hex Rhizome SHA is recorded by `main-55b710`. Align `nixpkg-canopy/Cargo.toml` to the verified source's exact Rhizome dependency: `rhizome = { git = "https://github.com/RogerNavelsaker/rhizome", rev = "<merged SHA>", default-features = false, features = ["turso"] }`. Regenerate `Cargo.lock` against the same source revision and Rhizome SHA. Update `nix/package.nix` `cargoHash` and `cargoLock.outputHashes` as applicable. Preserve default `doCheck` and dependency feature selections except for the explicit Canopy Rhizome feature alignment. Record source and package revisions, the shared pin, lock changes, final hashes, reproducible per-package Nix build command/result, and channel propagation evidence.
