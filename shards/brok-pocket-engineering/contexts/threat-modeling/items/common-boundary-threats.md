---
title: Threats to check at common boundaries
kind: fact
tags: [risk]
---

Browser to API: session theft, CSRF, IDOR, mass assignment. API to queue or webhook: forged or replayed messages,
missing signature checks, poison messages. Service to third party: SSRF, leaked API keys, over-broad scopes.
Multi-tenant data: cross-tenant reads via missing tenant filter. Admin and support tools: weaker auth, no audit.
