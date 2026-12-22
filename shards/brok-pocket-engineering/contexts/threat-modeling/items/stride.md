---
title: Apply STRIDE to each element and boundary crossing
kind: fact
tags: [convention]
relates_to:
  items: [data-flow-diagram, mitigations]
---

For each flow crossing a boundary ask: Spoofing (authentication), Tampering (integrity), Repudiation (audit
logs, non-repudiation), Information disclosure (confidentiality), Denial of service (availability), Elevation of
privilege (authorization). Each letter maps to the property it violates, which points to the mitigation family.
