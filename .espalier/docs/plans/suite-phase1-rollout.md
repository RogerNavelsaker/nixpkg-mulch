# nixpkg-mulch Phase 1 rollout

Owner: `nixpkg-mulch-66ee15`. Spec: `suite-phase1`.

The source PR #17 revision `55e0d7a8e46824adac21d2601b280ddfb80dae18` is a planning handoff only.

1. Wait for and record the separately verified Mulch source revision and the real merged 40-hex Rhizome SHA recorded by `main-55b710`; both execution gates are external references.
2. Align `nix/package.nix` fetch revision, version, hash and `cargoLock.outputHashes` with the verified source and shared pin; keep `Cargo.lock` aligned. Preserve `doCheck` and dependency features because no Mulch-specific changes are specified.
3. Record source and package revisions, hashes and lock updates, provenance/plan-token/stats and sandbox acceptance evidence, reproducible per-package Nix build command/result, and channel propagation.
