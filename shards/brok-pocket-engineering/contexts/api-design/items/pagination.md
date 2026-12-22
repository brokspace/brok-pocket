---
title: Paginate every list with cursors and a max page size
kind: fact
tags: [convention]
---

List endpoints take `page_size` (default and maximum enforced) and an opaque `page_token`; responses return
`next_page_token`, empty at the end (AIP-158). Offer filtering and ordering on indexed fields only. Why: unbounded
lists become outages, and offsets skip or repeat rows under concurrent writes.
