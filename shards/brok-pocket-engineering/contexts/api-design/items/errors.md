---
title: Errors use RFC 9457 problem details
kind: decision
tags: [convention]
---

Respond with `application/problem+json`: `type` (a URI documenting the error), `title`, `status`, `detail`,
`instance`, plus a stable machine `code` and per-field `errors` for validation. No stack traces, SQL or internal
hostnames. Why: one parseable shape for every client and error.
