---
title: Start from a data flow diagram with trust boundaries
kind: note
tags: [convention]
relates_to:
  items: [stride]
---

Draw external entities, processes, data stores and data flows, then mark trust boundaries wherever privilege,
ownership or network zone changes (browser to API, API to third party, service to database, tenant to tenant).
Label each flow with the data it carries and its sensitivity. Why: threats cluster where data crosses a boundary.
