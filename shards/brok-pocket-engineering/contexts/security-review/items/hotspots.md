---
title: Review the security hotspots in every diff
kind: fact
tags: [convention]
---

Look first at: authentication and session code, authorization checks and tenant filters, new endpoints and their
middleware, input parsing, file upload and download, outbound HTTP, crypto and random, secrets and config,
serialization, error handling that might fail open, dependency and CI changes. Missing checks matter as much as
wrong ones.
