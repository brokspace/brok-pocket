# AGENTS.md

Operating guide for coding agents and contributors working in `brokspace/brok-pocket`: a context shard (Pocket
Contexts) plus the `train-pocket` skill. Markdown and shell only: no code runs, no permissions.

## Layout

```text
contexts/<pocket>/POCKET.md     name (= folder), description, topics, applies_to, budget_tokens; summary body
contexts/<pocket>/items/*.md    knowledge items
contexts/<pocket>/pocket.json   written by `brok pocket build`: rebuild and commit it with every change
skills/train-pocket/            user-invoked skill; agents/openai.yaml holds its display name
scripts/check.sh                static checks (no brok needed); CI also runs `brok pocket check`
scripts/use-today.sh            bridge for brok older than 0.32
shard.json                      manifest
```

Read brok's [GLOSSARY.md](https://github.com/brokspace/brok/blob/main/GLOSSARY.md), `docs/memory.md` (Context
Packs, engineering knowledge) and `docs/shards.md` before changing the design. Use the glossary's terms ("Context
Pack", "shard", "skill shard"); this project adds "Pocket Context" and "context shard".

## Rules for pockets

- One topic per pocket; items generalise beyond one repository (no hostnames, people, clients, repo paths, secrets).
- Item `kind` is `note`, `decision` or `fact`; `constraint`, `convention`, `discovery`, `risk` are tags.
- Never set `brok_` keys: brok works them out (ADR 0027).
- One rule or fact per item, with its why, under 1200 characters.

## Git workflow

Every change reaches `main` through `staging`, the default branch. Branch from staging, use Conventional
Commits with a `Co-Authored-By:` trailer naming the agent, run `scripts/check.sh` (must print `ok`), open the
pull request against staging with the template filled in and turn on auto-merge. Never push to `staging` or
`main`, open or merge pull requests into `main`, or merge with `--admin`. Never weaken or skip a check.

## Conventions

- No em-dashes in prose.
- Issues: [brokspace/brok-pocket](https://github.com/brokspace/brok-pocket/issues). Ideas are judged against
  [brok's SCOPE.md](https://github.com/brokspace/brok/blob/main/SCOPE.md).
