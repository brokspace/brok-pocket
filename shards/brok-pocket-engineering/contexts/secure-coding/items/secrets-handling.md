---
title: Secrets live in a secret manager, never in code, logs or URLs
kind: fact
tags: [constraint, secrets]
---

Load secrets at runtime from a secret manager or injected environment; keep them out of source, images, client
bundles, URLs and logs. Use short-lived, least-privilege credentials and rotate on exposure. Add secret scanning
in pre-commit and CI. A leaked secret is revoked first, then removed from history. Why: committed credentials are
found by scanners within minutes (CWE-798).
