---
title: Choose consistency per operation, explicitly
kind: fact
tags: [convention, data]
---

Under a partition you pick consistency or availability (CAP); even without one you trade latency for consistency
(PACELC). Money, inventory and uniqueness need strong consistency or a single writer; feeds and counters can be
eventual. Document read-your-writes expectations and how conflicts resolve.
