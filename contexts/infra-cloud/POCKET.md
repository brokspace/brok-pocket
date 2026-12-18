---
name: infra-cloud
description: "Infrastructure as code, containers and cloud runtime defaults that keep environments reproducible and cheap."
topics: [infra, cloud, terraform, kubernetes, containers, aws]
applies_to:
  files: [Dockerfile, docker-compose.yml, compose.yaml, main.tf, Chart.yaml, kustomization.yaml, serverless.yml]
budget_tokens: 1000
---

Use when changing Dockerfiles, Terraform, Kubernetes manifests, CI deploy steps or cloud resources.
