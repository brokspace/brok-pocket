---
title: Read every line you are asked to review, in context
kind: note
tags: [convention]
---

Look at the whole file around the change, not only the diff hunk, and run or check out the code when behaviour is
not obvious. If you cannot review some part (domain, security, performance), say so and ask a qualified reviewer.
Why: bugs often sit in the code the diff calls or changes the meaning of.
