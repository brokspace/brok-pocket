---
title: Fail closed, log security events, never log secrets
kind: note
tags: [convention, logging]
---

On an exception in an auth or validation path, deny. Return generic errors to clients and keep detail in server
logs. Log authentication, authorization failures and admin actions with who, what and when; never log passwords,
tokens, keys or full card numbers, and neutralize newlines in logged input. Why: you need evidence to detect
attacks (OWASP A09), but logs leak too.
