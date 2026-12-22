---
title: "Review in order: design, correctness, tests, then style"
kind: fact
tags: [convention]
---

First: should this change exist and does it fit the system? Then: does it do what it claims, including edge cases,
errors, concurrency and security? Are there tests that would fail if it broke? Is it simpler than it could be, with
no speculative features? Names, comments that explain why, docs updated. Style last, ideally automated.
