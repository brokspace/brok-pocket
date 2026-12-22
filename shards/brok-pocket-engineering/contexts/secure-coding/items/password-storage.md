---
title: Store passwords with a slow, salted password hash
kind: fact
tags: [constraint, crypto, authn]
---

Use Argon2id (preferred), scrypt or bcrypt with library defaults or stronger; never MD5, SHA-1, SHA-256 alone or
reversible encryption. Compare tokens and MACs in constant time. Rate-limit and lock out login, reset and MFA
endpoints, and give the same response for unknown users. Why: fast hashes are cracked offline at billions of
guesses per second (CWE-916).
