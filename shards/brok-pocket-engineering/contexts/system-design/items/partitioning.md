---
title: Partition data by a key that spreads load and keeps queries local
kind: fact
tags: [convention, scalability]
---

Pick a shard or partition key from the dominant access pattern (tenant id, user id) so most queries hit one
partition. Watch for hot keys and skew; use consistent hashing or many virtual partitions to rebalance. Delay
sharding until vertical scaling, replicas and archiving are exhausted.
