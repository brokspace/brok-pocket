---
title: Return precise status codes
kind: fact
tags: [convention, http]
---

200 OK, 201 Created with `Location`, 202 Accepted for async work, 204 No Content. 400 malformed, 401 not
authenticated, 403 not allowed, 404 not found (also to hide existence), 409 conflict, 412 precondition failed,
422 semantically invalid, 429 rate limited with `Retry-After`. 5xx only for server faults. Never 200 with an
error body.
