# Changelog

All notable changes to this project are documented in this file.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-12-18

### Added

- Seven Pocket Contexts for dev environments: `fde`, `frontend-web`, `backend-services`, `ai-engineering`,
  `infra-cloud`, `data-engineering` and `design-system`.
- The `train-pocket` skill, to curate a pocket from a workspace.
- `scripts/check.sh` (static checks of the proposed limits, run by CI) and `scripts/use-today.sh` (use a pocket with
  today's brok, before context shards land in [brok#613](https://github.com/brokspace/brok/issues/613)).
- Release workflow: a `v*` tag builds `brok-pocket-<version>.tar.gz` with a GitHub artifact attestation.
