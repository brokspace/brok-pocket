---
title: Run CI with least privilege
kind: fact
tags: [constraint, ci]
---

Set `permissions: {}` (or `contents: read`) at the top of each workflow and grant per job. Do not run untrusted
PR code in `pull_request_target` or `workflow_run` with secrets; never interpolate `${{ github.event.* }}` into
`run:`, pass it through `env:`. Use OIDC federation instead of long-lived cloud keys. Set `persist-credentials:
false` on checkout. Why: CI is a high-value target (Scorecard Token-Permissions, Dangerous-Workflow).
