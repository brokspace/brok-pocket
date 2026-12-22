---
title: Use SAST, secret and dependency scanners, but read the code
kind: note
tags: [convention]
---

Run CodeQL or Semgrep, a secret scanner (gitleaks, trufflehog) and a dependency scanner on the diff, and triage
their output. Tools miss logic flaws such as broken authorization, race conditions and business abuse; those need a
human or agent reading the change with the threat in mind.
