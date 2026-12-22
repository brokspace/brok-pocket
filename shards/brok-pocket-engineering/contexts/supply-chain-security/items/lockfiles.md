---
title: Commit lockfiles and install from them in CI
kind: fact
tags: [constraint, dependencies]
---

Commit the lockfile and install with the frozen mode (`npm ci`, `pnpm install --frozen-lockfile`, `cargo build
--locked`, `pip install --require-hashes`, `go mod verify`). Why: reproducible builds, and a compromised new release
cannot slip in between review and build.
