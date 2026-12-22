---
title: Prefer the simplest design that meets the SLO
kind: decision
tags: [convention]
---

A modular monolith on one relational database, with replicas and a cache, serves most products for years. Add a
service, a queue or a new datastore only for a named need (independent scaling, team ownership, isolation of a
failure domain). Each component adds operations, latency and failure modes.
