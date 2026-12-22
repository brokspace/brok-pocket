---
title: For every new route or query ask who can call it on what
kind: fact
tags: [convention, authz]
---

Check the new path is behind authentication, enforces the right role, and scopes data by owner or tenant. Compare
with sibling endpoints: a route that skips the decorator or middleware the others use is a classic bug. Check mass
assignment of fields such as `role`, `owner_id`, `price`.
