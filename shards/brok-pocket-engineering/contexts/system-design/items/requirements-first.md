---
title: Start from requirements and numbers
kind: decision
tags: [convention]
---

Before boxes and arrows, write the functional scope, the non-functional targets (latency p99, availability SLO,
durability, RPO and RTO), and back-of-envelope numbers: requests per second at peak, read to write ratio, data size
per year, payload sizes. Why: most designs fail by solving a scale they do not have or missing one they do.
