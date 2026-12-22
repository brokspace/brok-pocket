---
title: Sign artifacts keylessly with Sigstore
kind: fact
tags: [convention, release]
---

Sign containers and blobs with cosign keyless signing (OIDC identity, Fulcio certificate, Rekor transparency log)
and verify the expected identity and issuer at deploy, not just that a signature exists. Why: no long-lived signing
key to leak, and every signature is publicly auditable.
