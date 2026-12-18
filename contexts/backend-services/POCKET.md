---
name: backend-services
description: "How to build HTTP and event-driven backend services that are safe to retry, observe and evolve."
topics: [backend, api, rest, events, persistence]
applies_to:
  languages: [Java, Kotlin, Go, Python, TypeScript, JavaScript, C#, Rust]
  files: [openapi.yaml, openapi.yml, openapi.json, pom.xml, build.gradle, go.mod, package.json, pyproject.toml]
budget_tokens: 1200
---

Rules for service boundaries: request validation, error model, idempotency, pagination, versioning and the
outbox pattern for events. Use them when adding or changing an endpoint, a consumer or a schema.
