---
title: One isolated workspace per client
kind: fact
tags: [constraint, security]
---

Client code lives in an isolated workspace (`brok isolate`), so global memories and other clients' knowledge never
reach it, and nothing from it reaches yours.
