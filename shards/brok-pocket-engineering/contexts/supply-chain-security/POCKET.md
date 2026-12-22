---
name: supply-chain-security
description: "Software supply chain security: dependencies, lockfiles, SBOM, SLSA provenance, signing and CI hardening."
topics: [security, supply-chain, slsa, sbom, ci, dependencies]
applies_to:
  files: [package-lock.json, pnpm-lock.yaml, yarn.lock, Cargo.lock, go.sum, poetry.lock, uv.lock, requirements.txt, Gemfile.lock, pom.xml, build.gradle, Dockerfile]
  paths: [".github/workflows/**"]
budget_tokens: 1500
---

Rules for what you depend on, how you build it and how others can verify what you ship. Use when adding a
dependency, editing a CI workflow, a Dockerfile or a release pipeline.

## Sources and credits

Items are original writing by Brokspace contributors, licensed MIT like this repository; no text is copied from the sources.
Share-alike (CC BY-SA) sources are cited for ideas only.

- [SLSA specification v1.0](https://slsa.dev/spec/v1.0/): Community Specification License 1.0
- [OpenSSF Scorecard checks](https://github.com/ossf/scorecard/blob/main/docs/checks.md): Apache-2.0
- [Sigstore documentation](https://docs.sigstore.dev/): Apache-2.0
- [NIST SP 800-218 Secure Software Development Framework (SSDF)](https://csrc.nist.gov/pubs/sp/800/218/final): US Government work, public domain
- [GitHub Actions security hardening](https://docs.github.com/actions/security-for-github-actions/security-guides/security-hardening-for-github-actions): public documentation, paraphrased
