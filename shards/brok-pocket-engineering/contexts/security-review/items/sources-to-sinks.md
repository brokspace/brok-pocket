---
title: Trace untrusted sources to dangerous sinks
kind: decision
tags: [convention]
---

List the inputs the change introduces or reads (HTTP params, headers, files, messages, env, DB rows written by
users, LLM output) and follow each to sinks: SQL or NoSQL queries, shell, file paths, HTML output, redirects,
outbound URLs, deserializers, eval and templates, logs. A finding needs a reachable path with no adequate control.
