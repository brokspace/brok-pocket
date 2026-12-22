---
title: Secure every endpoint by default
kind: fact
tags: [constraint, security]
---

Authenticate every endpoint unless explicitly public; authorize per object (OWASP API1, BOLA) and per field when
responses vary by role. Allowlist writable fields to block mass assignment. Rate-limit and cap request size,
page size and query complexity. Never put secrets or tokens in URLs.
