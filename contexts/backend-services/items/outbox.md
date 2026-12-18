---
title: Publish events through a transactional outbox
kind: decision
tags: [convention, events, persistence]
---

Write the state change and the event row in the same database transaction; a relay publishes outbox rows and marks
them sent. Consumers are idempotent by event id. Why: "save then publish" loses or duplicates events on a crash.
