---
title: Produce signed build provenance for releases
kind: decision
tags: [convention, release]
---

Build release artifacts on a hosted CI runner from a tagged commit, never on a laptop, and emit SLSA provenance
(for example `actions/attest-build-provenance` or the SLSA GitHub generator). Consumers verify with `gh
attestation verify` or `slsa-verifier`. Why: provenance proves which source and builder made the artifact (SLSA
Build L2 to L3).
