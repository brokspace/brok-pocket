---
title: Evolve without breaking clients
kind: decision
tags: [constraint, versioning]
---

Additive changes only within a version: new optional fields, new endpoints, new enum values documented as open.
Breaking: removing or renaming fields, changing types or meaning, new required inputs, stricter validation. Clients
must ignore unknown fields. Put the major version in the path (`/v1`) or a header and support the old one for a
published deprecation period with `Deprecation` and `Sunset` headers.
