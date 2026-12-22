---
title: Pin CI actions and base images by digest
kind: fact
tags: [constraint, ci]
---

Reference third-party GitHub Actions by full commit SHA with the version in a comment, and container base images
by `@sha256:` digest; let the update bot bump them. Why: tags are mutable; a hijacked tag runs attacker code in
your pipeline with its secrets (Scorecard Pinned-Dependencies).
