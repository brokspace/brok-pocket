---
title: Validate untrusted input at the boundary with an allowlist schema
kind: decision
tags: [constraint, validation]
---

Parse every external input (body, query, headers, files, messages, env from users) into a typed object with a schema:
type, length, range, format and an allowlist of values. Reject, do not repair. Validation is not output encoding:
you still parameterize queries and encode output. Why: most injection and logic bugs start with data that was
never constrained (CWE-20).
