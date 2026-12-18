---
title: Pipeline steps are idempotent and partitioned by date
kind: fact
tags: [constraint, pipelines]
---

A step can be re-run for one partition and produces the same result (merge or overwrite the partition, never append
blindly). Why: backfills and retries are routine.
