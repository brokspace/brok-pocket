---
title: Rate severity by impact and exploitability
kind: fact
tags: [convention, risk]
---

Critical: unauthenticated RCE, auth bypass, cross-tenant data access at scale. High: authenticated RCE, SQLi, IDOR
on sensitive data, stored XSS in privileged views, leaked secrets. Medium: reflected XSS, CSRF on state changes,
SSRF to internal-only targets, weak crypto. Low: info leaks, missing headers. Use CVSS v4 when a score is needed.
