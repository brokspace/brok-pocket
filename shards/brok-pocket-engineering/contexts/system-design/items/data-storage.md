---
title: Pick storage by access pattern and guarantees
kind: fact
tags: [convention, data]
---

Default to a relational database for transactional data with relations and constraints. Use a key-value or wide
column store for very high write rates with simple key access, a search engine for text and faceted queries, object
storage for blobs, a time-series store for metrics. Keep one system of record per entity.
