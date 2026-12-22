# Changelog

All notable changes to this project are documented in this file.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- `shards/brok-pocket-engineering`: a second context shard with 7 official Pocket Contexts, original MIT writing with
  cited sources: secure-coding, threat-modeling, supply-chain-security, code-review, security-review, api-design and
  system-design (brokspace/hub#215). CI checks and builds every shard under `shards/`.

### Changed

- README: the Hub's Pocket Context type is live, and the creation tutorial is linked (#9).
- CI pins brokspace/brok-shard-check to its first release, v0.2.0 (`bd8575d`), instead of a staging commit (brokspace/brok-shard-check#16).

## [0.1.1] - 2026-12-18

### Changed

- Needs brok 0.32 or newer (`brok` in `shard.json`), which installs context shards: the README shows
  `brok shard install` instead of the proposal status, and keeps `scripts/use-today.sh` for older brok
  ([#1](https://github.com/brokspace/brok-pocket/issues/1)).
- CI runs `brok pocket check` and installs the shard in a scratch workspace with the latest brok release, next to
  `scripts/check.sh`; a `Shard check` workflow runs brok-shard-check on pull requests.

### Added

- Each pocket ships the `pocket.json` that `brok pocket build` compiles (CI checks it matches the sources), and
  `shard.json` names its `repository`, as brok-shard-check asks for a public registry.

## [0.1.0] - 2026-12-18

### Added

- Seven Pocket Contexts for dev environments: `fde`, `frontend-web`, `backend-services`, `ai-engineering`,
  `infra-cloud`, `data-engineering` and `design-system`.
- The `train-pocket` skill, to curate a pocket from a workspace.
- `scripts/check.sh` (static checks of the proposed limits, run by CI) and `scripts/use-today.sh` (use a pocket with
  today's brok, before context shards land in [brok#613](https://github.com/brokspace/brok/issues/613)).
- Release workflow: a `v*` tag builds `brok-pocket-<version>.tar.gz` with a GitHub artifact attestation.
