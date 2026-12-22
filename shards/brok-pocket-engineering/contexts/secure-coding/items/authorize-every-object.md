---
title: Check authorization on every request, per object, on the server
kind: decision
tags: [constraint, authz]
---

Deny by default. For each request check that the caller may perform this action on this specific resource (owner,
tenant, role), in server code close to the data access, not only in the UI or the router. Scope queries by tenant
or owner instead of fetching then checking. Never trust IDs, roles or prices sent by the client. Why: broken access
control and IDOR (CWE-639, CWE-862) are the top OWASP risk.
