# Canopy Phase 1 packaging verification

One actionable package verification ticket; local graph edges remain empty. Cross-repo source and shared Rhizome gates are tracked only by references.

1. Wait for the verified Canopy source revision and merged Rhizome SHA recorded by `main-55b710`; the source draft pointer is planning context, not verification evidence.
2. Align `nixpkg-canopy/Cargo.toml` to the verified source with exact merged 40-hex SHA, `default-features = false`, and `features = ["turso"]`; regenerate `Cargo.lock` for that same SHA.
3. Update and report `nix/package.nix` `cargoHash` and `cargoLock.outputHashes` as applicable. Preserve default `doCheck` and dependency feature choices except the explicit Canopy Rhizome alignment.
4. Run the reproducible per-package Nix build and record exact command/result, source revision, shared pin, package revision, manifest/lock changes, and channel propagation evidence.
5. Send closure evidence to global packaging seed `main-f33057` and coordinator consumer `main-2b7200`; never add cross-repo IDs as local dependency edges.

Pinned global context: Home PR #27 at `e7e96af220b406279a1c0c968d5a28e836cbb476`; global artifacts `suite-phase1` and `suite-phase1-rollout`; coordinator owner `main-96eb41`. Both local Espalier records are owned by `nixpkg-canopy-d40804`.
