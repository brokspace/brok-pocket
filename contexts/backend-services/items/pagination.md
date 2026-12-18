---
title: List endpoints use cursor pagination with a hard limit
kind: fact
tags: [convention, api, performance]
---

Lists take `limit` (default 20, max 100) and an opaque `cursor`; responses return `next_cursor`. Offset pagination
is avoided on large tables. Why: stable pages under concurrent writes and bounded query cost.
