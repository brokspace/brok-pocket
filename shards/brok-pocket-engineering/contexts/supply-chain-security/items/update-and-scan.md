---
title: Automate updates and vulnerability scanning
kind: fact
tags: [convention, dependencies]
---

Enable Dependabot or Renovate with grouped, regular updates and a short cooldown for brand new releases; run a
vulnerability scanner (OSV-Scanner, `npm audit`, `cargo audit`, `pip-audit`, Trivy for images) in CI. Triage by
reachability and exploitability, not by count. Why: most exploited flaws have a fix that was never applied.
