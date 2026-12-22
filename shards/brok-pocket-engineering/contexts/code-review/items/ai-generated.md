---
title: Review agent-written code as if a new contributor wrote it
kind: note
tags: [risk, ai]
---

AI-assisted diffs can be plausible but wrong: invented APIs, unused helpers, weakened or deleted tests, swallowed
errors, over-broad changes. Run the tests, check every new dependency exists and is the intended package, and ask
for the smallest change that solves the issue.
