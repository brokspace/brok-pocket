---
title: Constrain server-side fetches and file paths
kind: fact
tags: [risk, ssrf]
---

When the server fetches a user-supplied URL, allowlist schemes and hosts, resolve and block private, loopback and
metadata addresses (169.254.169.254), and disable redirects or re-check them. For file paths, map user input to
IDs or canonicalize and confirm the result stays under the base directory. Why: SSRF (CWE-918) reaches cloud
metadata; path traversal (CWE-22) reads arbitrary files.
