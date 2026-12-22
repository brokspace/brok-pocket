# brok-pocket-engineering

Official Pocket Contexts for security, review and design (brokspace/hub#215). A separate context shard because a
shard takes at most 10 pockets and the root `brok-pocket` shard already has 7.

| Pocket | Items | Budget |
|---|---|---|
| secure-coding | 10 | 1800 |
| threat-modeling | 9 | 1400 |
| supply-chain-security | 9 | 1500 |
| code-review | 9 | 1400 |
| security-review | 8 | 1400 |
| api-design | 9 | 1500 |
| system-design | 10 | 1800 |

Items are original writing by Brokspace contributors, MIT. Each `POCKET.md` lists its sources and their licenses;
share-alike sources (OWASP, CC BY-SA 4.0) are cited for ideas only, and no text is copied from them.

## Preview vectors

`brok pocket preview contexts/<pocket> "<task>"` (brok 0.38.0) ranks the expected item first:

| Pocket | Task | Expected top item |
|---|---|---|
| secure-coding | add a SQL query filtered by user-supplied sort column | parameterized-queries |
| secure-coding | store user passwords for login | password-storage |
| secure-coding | fetch a webhook URL provided by the user | ssrf-and-paths |
| threat-modeling | add an LLM agent that can call tools | llm-features |
| threat-modeling | draw trust boundaries for the admin panel | data-flow-diagram |
| threat-modeling | threat model the new payment webhook integration | record-model, four-questions |
| supply-chain-security | add a new npm dependency | new-dependency |
| supply-chain-security | harden the GitHub Actions release workflow | slsa-provenance, pin-actions, ci-least-privilege |
| supply-chain-security | generate an SBOM and sign the container image | sbom, signing |
| code-review | review code written by an AI agent | ai-generated |
| code-review | split a large PR into smaller ones | small-prs |
| code-review | review this pull request | small-prs, read-everything |
| security-review | security review of a new upload endpoint | hotspots |
| security-review | rate the severity of an IDOR finding | severity |
| security-review | write a vulnerability report | report-format |
| api-design | which status code for a validation error | errors, status-codes |
| api-design | rename a field without breaking clients | compatibility |
| api-design | add pagination to the list orders endpoint | pagination in the top 3 |
| system-design | add a cache in front of the database | caching |
| system-design | write an ADR for choosing a message queue | async-queues, adr |
| system-design | handle timeouts and retries to a slow dependency | failure-handling |

## Release

The Hub reads one package per repository release. Until this shard has its own release path (its own repository,
or a release workflow that packages `shards/<name>/`), install it from a checkout: `brok shard install
shards/brok-pocket-engineering`.
