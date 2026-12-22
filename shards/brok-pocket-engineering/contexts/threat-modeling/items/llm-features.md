---
title: Model LLM and agent features as untrusted input and output
kind: fact
tags: [risk, ai]
---

Text retrieved by or sent to a model (web pages, documents, tool results) can carry prompt injection. Treat model
output as untrusted: validate before executing tools, scope tool permissions to the user, require confirmation for
irreversible actions and keep secrets out of prompts. See OWASP Top 10 for LLM Applications.
