---
title: Keep changes small and single-purpose
kind: decision
tags: [convention, constraint]
---

One logical change per pull request, around 100 to 300 changed lines; separate refactors and renames from behaviour
changes; split by layer or feature flag when larger. Include the related tests in the same change. Why: small
changes are reviewed faster, more thoroughly and are easier to revert.
