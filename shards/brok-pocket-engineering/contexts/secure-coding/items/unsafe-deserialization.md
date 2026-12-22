---
title: Do not deserialize untrusted data into objects
kind: fact
tags: [risk, injection]
---

Accept JSON or another data-only format into explicit types. Avoid native object deserializers on untrusted input
(Java `ObjectInputStream`, Python `pickle`, YAML full loaders, .NET `BinaryFormatter`, PHP `unserialize`). Use
`yaml.safe_load` and disable polymorphic typing in JSON mappers. Why: gadget chains turn deserialization into
remote code execution (CWE-502).
