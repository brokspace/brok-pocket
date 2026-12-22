---
title: Vet a new dependency before adding it
kind: decision
tags: [convention, dependencies]
---

Before adding a package check: is it needed (could 30 lines do), maintained (recent releases, more than one
maintainer), widely used, OpenSSF Scorecard result, license compatible, transitive footprint, install scripts.
Check the exact name for typosquats. Why: every dependency is code you run with your privileges.
