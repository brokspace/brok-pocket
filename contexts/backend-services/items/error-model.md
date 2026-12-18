---
title: One error model for every endpoint (RFC 9457 problem details)
kind: decision
tags: [convention, api]
---

Errors return `application/problem+json` with `type`, `title`, `status`, `detail` and a stable machine code.
Never leak stack traces or SQL. Why: clients handle one shape, and support can search by code.
