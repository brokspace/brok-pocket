---
title: Never build queries or commands by string concatenation
kind: fact
tags: [constraint, injection]
---

Use parameterized queries or an ORM's bound parameters for SQL and NoSQL; never format user data into query text.
Identifiers (table, column, sort field) come from an allowlist map. For OS commands call the program with an argv
array, no shell, and validate arguments; prefer a library over a subprocess. Same rule for LDAP, XPath and template
engines. Why: injection (CWE-89, CWE-78) is still in the CWE Top 25.
