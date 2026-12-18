---
title: Schema changes follow expand, migrate, contract
kind: decision
tags: [convention, schema]
---

Add the new column or table first, backfill and switch readers and writers, remove the old one in a later release.
Never rename or drop in the same deploy that changes the code. Why: zero-downtime and rollback.
