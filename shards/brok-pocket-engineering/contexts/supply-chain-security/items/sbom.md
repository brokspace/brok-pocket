---
title: Generate an SBOM per release
kind: fact
tags: [convention, release]
---

Generate an SPDX or CycloneDX SBOM from the built artifact (Syft, `cargo cyclonedx`, the build tool's plugin)
and attach or attest it with the release. Why: when the next critical CVE lands you can answer "are we affected"
in minutes (NIST SSDF PS.3, executive order 14028 guidance).
