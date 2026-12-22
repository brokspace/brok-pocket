---
name: api-design
description: "Designing HTTP and REST APIs: resources, methods, status codes, errors, pagination, versioning and compatibility."
topics: [api, rest, http, openapi, design]
applies_to:
  files: [openapi.yaml, openapi.yml, openapi.json, swagger.json, "*.proto"]
budget_tokens: 1500
---

Rules for designing an HTTP API that is predictable for clients and can evolve without breaking them. Use when
adding or changing an endpoint, an OpenAPI or protobuf contract, or reviewing an API proposal.

## Sources and credits

Items are original writing by Brokspace contributors, licensed MIT like this repository; no text is copied from the sources.
Share-alike (CC BY-SA) sources are cited for ideas only.

- [RFC 9110 HTTP Semantics](https://www.rfc-editor.org/rfc/rfc9110): IETF Trust, BSD-style for code; text paraphrased
- [RFC 9457 Problem Details for HTTP APIs](https://www.rfc-editor.org/rfc/rfc9457): IETF Trust
- [Google API Improvement Proposals (AIP)](https://google.aip.dev/): CC BY 4.0
- [Microsoft REST API Guidelines](https://github.com/microsoft/api-guidelines): CC BY 4.0
- [OWASP API Security Top 10 (2023)](https://owasp.org/API-Security/): CC BY-SA 4.0
