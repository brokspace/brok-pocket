---
title: Write the contract first and lint it
kind: note
tags: [convention]
---

Write or update the OpenAPI (or protobuf) spec in the same pull request as the code, lint it (Spectral,
`buf lint`, `buf breaking`) in CI, and generate docs and clients from it. Include examples for requests, responses
and errors. Why: the spec is what clients code against; drift breaks them silently.
