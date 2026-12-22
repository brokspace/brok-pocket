---
title: Use vetted high-level crypto APIs; never roll your own
kind: decision
tags: [constraint, crypto]
---

Use an AEAD (AES-GCM, ChaCha20-Poly1305) through a high-level library (libsodium, Tink, the platform's crypto) with
unique nonces. Random values for tokens, IDs and keys come from a CSPRNG (`secrets`, `crypto.randomBytes`,
`SecureRandom`), never `Math.random` or `random`. Verify TLS certificates; never disable verification. Keys live
in a KMS. Why: ECB, static IVs and weak RNG (CWE-327, CWE-338) break otherwise good designs.
