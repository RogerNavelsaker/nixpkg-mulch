# nixpkg-mulch Phase 1 packaging contract

## Objective
Package the verified Mulch Phase 1 source against the merged shared Rhizome pin and produce reproducible Nix and channel evidence.

## Owner
Local Seeds task: `nixpkg-mulch-66ee15`.

## Constraints

- Cross-repo references: Home PR #27 at `e7e96af220b406279a1c0c968d5a28e836cbb476`, global spec `suite-phase1`, plan `suite-phase1-rollout`, coordinator epic `main-96eb41`, and closure `main-f33057`.
- Source handoff: RogerNavelsaker/mulch draft PR #17 at planning revision `55e0d7a8e46824adac21d2601b280ddfb80dae18`. This is not the verified source execution revision.
- Execution gates: the separately verified Mulch source revision and the real merged 40-hex Rhizome pin recorded by `main-55b710`. These remain external references, not local Seeds edges.
- Scope: `nix/package.nix` fetch revision, version and hash, `cargoLock.outputHashes`, and `Cargo.lock` alignment as applicable. Preserve `doCheck` and dependency features unless the global spec explicitly requires changes; it prescribes no Mulch-specific changes.

## Acceptance

- Record exact source verified SHA, shared Rhizome SHA, package commit/revision, `cargoHash`/`outputHashes`, and lockfile updates.
- Verify global spec provenance, plan-token and `--stats` behavior, plus applicable sandbox and non-root Turso acceptance evidence.
- After both gates pass, run `nix build .#default --no-link --print-out-paths` from the nixpkg-mulch repository root. Success requires exit 0 and the built output store path; record the exact result.
- Record channel propagation evidence.
