---
title: Fix the class, not the instance
kind: decision
tags: [convention]
---

Prefer a fix that removes the bug class: a safe query builder, a central authorization helper, auto-escaping,
a URL fetcher with an allowlist. Add a regression test and, when possible, a lint or SAST rule (Semgrep, CodeQL)
so the pattern cannot return. Look for the same pattern elsewhere in the codebase.
