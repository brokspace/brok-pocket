---
title: Small, pinned, non-root container images
kind: fact
tags: [convention, containers, security]
---

Multi-stage builds, base images pinned by digest from the approved registry, a non-root user, no secrets in layers
(build secrets or runtime injection), health checks and resource requests/limits set.
