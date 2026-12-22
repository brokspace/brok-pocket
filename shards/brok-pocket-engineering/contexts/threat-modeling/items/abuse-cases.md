---
title: Write abuse cases next to use cases
kind: note
tags: [convention]
---

For each user story write how a malicious user, a compromised dependency or an insider would misuse it: replaying
a request, enumerating IDs, uploading a polyglot file, abusing a free tier, racing two requests. Turn each into
a test or an acceptance criterion. Why: attackers use features as designed, just not as intended.
