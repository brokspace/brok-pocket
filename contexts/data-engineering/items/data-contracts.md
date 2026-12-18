---
title: Shared datasets have a contract and quality checks
kind: fact
tags: [convention, quality]
---

A consumed dataset declares owner, schema, freshness and checks (not null, unique keys, accepted values, row count
bounds) that run in the pipeline and block publication on failure.
